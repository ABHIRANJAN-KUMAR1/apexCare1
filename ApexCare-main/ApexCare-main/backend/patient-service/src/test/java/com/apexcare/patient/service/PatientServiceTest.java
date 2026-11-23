package com.apexcare.patient.service;

import com.apexcare.patient.dto.PatientRequest;
import com.apexcare.patient.dto.PatientResponse;
import com.apexcare.patient.entity.Gender;
import com.apexcare.patient.entity.Patient;
import com.apexcare.patient.entity.PatientStatus;
import com.apexcare.patient.entity.Role;
import com.apexcare.patient.exception.AuthorizationException;
import com.apexcare.patient.exception.ResourceNotFoundException;
import com.apexcare.patient.repository.AdmissionRecordRepository;
import com.apexcare.patient.repository.PatientRepository;
import com.apexcare.patient.security.JwtPrincipal;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class PatientServiceTest {

    @Mock
    private PatientRepository repository;

    @Mock
    private UniquePatientIdService uniquePatientIdService;

    @Mock
    private AuditLogService auditLogService;

    @Mock
    private AdmissionRecordRepository admissionRecordRepository;

    @InjectMocks
    private PatientService patientService;

    private Patient createMockPatient(UUID id) {
        Patient patient = new Patient();
        patient.setId(id);
        patient.setFirstName("Aarav");
        patient.setLastName("Patel");
        patient.setDateOfBirth(LocalDate.of(1990, 5, 20));
        patient.setGender(Gender.MALE);
        patient.setBloodGroup(com.apexcare.patient.entity.BloodGroup.O_POSITIVE);
        patient.setPhone("9876543210");
        patient.setEmail("aarav.patel@example.com");
        patient.setStatus(PatientStatus.ACTIVE);
        return patient;
    }

    @Test
    @DisplayName("Staff (Receptionist) can create a new patient successfully")
    void create_byReceptionist_shouldSavePatient() {
        JwtPrincipal principal = new JwtPrincipal(UUID.randomUUID(), "receptionist1", Role.RECEPTIONIST, null, null);

        PatientRequest request = new PatientRequest();
        request.setFirstName("Aarav");
        request.setLastName("Patel");
        request.setDateOfBirth(LocalDate.of(1990, 5, 20));
        request.setGender(Gender.MALE);
        request.setPhone("9876543210");
        request.setEmail("aarav.patel@example.com");

        UUID generatedId = UUID.randomUUID();
        when(uniquePatientIdService.nextId()).thenReturn("APX-2026-0001");
        when(repository.save(any(Patient.class))).thenAnswer(invocation -> {
            Patient p = invocation.getArgument(0);
            p.setId(generatedId);
            return p;
        });

        PatientResponse response = patientService.create(request, principal);

        assertThat(response).isNotNull();
        assertThat(response.getFirstName()).isEqualTo("Aarav");
        assertThat(response.getLastName()).isEqualTo("Patel");
    }

    @Test
    @DisplayName("Doctor is restricted from registering a new patient")
    void create_byDoctor_shouldThrowAuthorizationException() {
        JwtPrincipal principal = new JwtPrincipal(UUID.randomUUID(), "doctor1", Role.DOCTOR, null, "DOC-1");
        PatientRequest request = new PatientRequest();
        request.setFirstName("Rohan");
        request.setLastName("Sharma");

        assertThatThrownBy(() -> patientService.create(request, principal))
                .isInstanceOf(AuthorizationException.class)
                .hasMessageContaining("Doctors are not allowed to register patients");
    }

    @Test
    @DisplayName("Staff can retrieve an existing patient by ID")
    void get_existingPatient_shouldReturnResponse() {
        UUID patientId = UUID.randomUUID();
        JwtPrincipal principal = new JwtPrincipal(UUID.randomUUID(), "admin", Role.ADMIN, null, null);
        Patient mockPatient = createMockPatient(patientId);

        when(repository.findById(patientId)).thenReturn(Optional.of(mockPatient));

        PatientResponse response = patientService.get(patientId, principal);

        assertThat(response).isNotNull();
        assertThat(response.getId()).isEqualTo(patientId);
        assertThat(response.getFirstName()).isEqualTo("Aarav");
    }

    @Test
    @DisplayName("Get patient by non-existent ID should throw ResourceNotFoundException")
    void get_nonExistent_shouldThrowResourceNotFoundException() {
        UUID patientId = UUID.randomUUID();
        JwtPrincipal principal = new JwtPrincipal(UUID.randomUUID(), "nurse1", Role.NURSE, null, null);

        when(repository.findById(patientId)).thenReturn(Optional.empty());

        assertThatThrownBy(() -> patientService.get(patientId, principal))
                .isInstanceOf(ResourceNotFoundException.class);
    }

    @Test
    @DisplayName("Staff can list patients with pagination")
    void list_byStaff_shouldReturnPagedResults() {
        JwtPrincipal principal = new JwtPrincipal(UUID.randomUUID(), "receptionist1", Role.RECEPTIONIST, null, null);
        Patient mockPatient = createMockPatient(UUID.randomUUID());
        Page<Patient> mockPage = new PageImpl<>(List.of(mockPatient));

        when(repository.findAll(any(PageRequest.class))).thenReturn(mockPage);

        Page<PatientResponse> result = patientService.list(null, null, PageRequest.of(0, 10), principal);

        assertThat(result).isNotNull();
        assertThat(result.getContent()).hasSize(1);
        assertThat(result.getContent().get(0).getFirstName()).isEqualTo("Aarav");
    }
}
