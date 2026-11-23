package com.apexcare.appointment.service;

import com.apexcare.appointment.client.AuthClient;
import com.apexcare.appointment.client.BillingClient;
import com.apexcare.appointment.client.PatientClient;
import com.apexcare.appointment.dto.ApiResponse;
import com.apexcare.appointment.dto.AppointmentRequest;
import com.apexcare.appointment.dto.AppointmentResponse;
import com.apexcare.appointment.dto.DoctorRemote;
import com.apexcare.appointment.dto.PatientRemote;
import com.apexcare.appointment.entity.Appointment;
import com.apexcare.appointment.entity.AppointmentStatus;
import com.apexcare.appointment.entity.Role;
import com.apexcare.appointment.exception.AppointmentConflictException;
import com.apexcare.appointment.exception.AuthorizationException;
import com.apexcare.appointment.repository.AppointmentRepository;
import com.apexcare.appointment.security.JwtPrincipal;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class AppointmentServiceTest {

    @Mock
    private AppointmentRepository repository;

    @Mock
    private PatientClient patientClient;

    @Mock
    private AuthClient authClient;

    @Mock
    private BillingClient billingClient;

    private AppointmentService appointmentService;

    @BeforeEach
    void setUp() {
        appointmentService = new AppointmentService(repository, patientClient, authClient, billingClient, new BigDecimal("500.00"));
    }

    private PatientRemote createMockPatient(UUID id) {
        PatientRemote p = new PatientRemote();
        p.setPatientId(id);
        p.setUniquePatientId("APX-2026-1001");
        p.setFirstName("Rohan");
        p.setLastName("Sharma");
        p.setStatus("ACTIVE");
        return p;
    }

    private DoctorRemote createMockDoctor(UUID id) {
        DoctorRemote d = new DoctorRemote();
        d.setId(id);
        d.setFirstName("Dr. Ananya");
        d.setLastName("Verma");
        d.setRole("DOCTOR");
        d.setEnabled(true);
        d.setDoctorCode("DOC-44");
        return d;
    }

    @Test
    @DisplayName("Receptionist books appointment successfully when doctor and patient are active")
    void bookAppointment_byReceptionist_success() {
        UUID patientId = UUID.randomUUID();
        UUID doctorId = UUID.randomUUID();
        JwtPrincipal principal = new JwtPrincipal(UUID.randomUUID(), "receptionist1", Role.RECEPTIONIST, null, null);

        AppointmentRequest request = new AppointmentRequest();
        request.setPatientId(patientId);
        request.setDoctorId(doctorId);
        request.setAppointmentDate(LocalDate.now().plusDays(2));
        request.setStartTime(LocalTime.of(10, 0));
        request.setEndTime(LocalTime.of(10, 30));
        request.setReason("Cardiology Consultation");

        when(patientClient.getPatient(patientId)).thenReturn(ApiResponse.ok("OK", createMockPatient(patientId)));
        when(authClient.getDoctor(doctorId)).thenReturn(ApiResponse.ok("OK", createMockDoctor(doctorId)));
        when(repository.countOverlaps(any(), any(), any(), any(), any(), any())).thenReturn(0L);

        UUID apptId = UUID.randomUUID();
        when(repository.save(any(Appointment.class))).thenAnswer(invocation -> {
            Appointment a = invocation.getArgument(0);
            a.setId(apptId);
            return a;
        });

        AppointmentResponse response = appointmentService.create(request, principal);

        assertThat(response).isNotNull();
        assertThat(response.getPatientName()).contains("Rohan");
        assertThat(response.getDoctorName()).contains("Ananya");
        assertThat(response.getStatus()).isEqualTo(AppointmentStatus.SCHEDULED);
    }

    @Test
    @DisplayName("Booking fails when requested slot overlaps with an existing appointment")
    void bookAppointment_overlappingSlot_shouldThrowException() {
        UUID patientId = UUID.randomUUID();
        UUID doctorId = UUID.randomUUID();
        JwtPrincipal principal = new JwtPrincipal(UUID.randomUUID(), "receptionist1", Role.RECEPTIONIST, null, null);

        AppointmentRequest request = new AppointmentRequest();
        request.setPatientId(patientId);
        request.setDoctorId(doctorId);
        request.setAppointmentDate(LocalDate.now().plusDays(2));
        request.setStartTime(LocalTime.of(10, 0));
        request.setEndTime(LocalTime.of(10, 30));

        when(patientClient.getPatient(patientId)).thenReturn(ApiResponse.ok("OK", createMockPatient(patientId)));
        when(authClient.getDoctor(doctorId)).thenReturn(ApiResponse.ok("OK", createMockDoctor(doctorId)));
        when(repository.countOverlaps(any(), any(), any(), any(), any(), any())).thenReturn(1L);

        assertThatThrownBy(() -> appointmentService.create(request, principal))
                .isInstanceOf(AppointmentConflictException.class)
                .hasMessageContaining("Appointment time overlaps");
    }

    @Test
    @DisplayName("Doctor is restricted from self-booking appointments")
    void bookAppointment_byDoctor_shouldThrowAuthorizationException() {
        JwtPrincipal principal = new JwtPrincipal(UUID.randomUUID(), "doctor1", Role.DOCTOR, null, "DOC-1");
        AppointmentRequest request = new AppointmentRequest();

        assertThatThrownBy(() -> appointmentService.create(request, principal))
                .isInstanceOf(AuthorizationException.class)
                .hasMessageContaining("Doctors are not allowed to book appointments");
    }

    @Test
    @DisplayName("Doctor can transition appointment status from SCHEDULED to IN_PROGRESS")
    void updateStatus_doctorCanProgressAppointment() {
        UUID apptId = UUID.randomUUID();
        UUID doctorId = UUID.randomUUID();
        JwtPrincipal principal = new JwtPrincipal(doctorId, "doctor1", Role.DOCTOR, null, "DOC-1");

        Appointment appt = new Appointment();
        appt.setId(apptId);
        appt.setDoctorId(doctorId);
        appt.setStatus(AppointmentStatus.SCHEDULED);

        when(repository.findById(apptId)).thenReturn(Optional.of(appt));
        when(repository.save(any(Appointment.class))).thenAnswer(invocation -> invocation.getArgument(0));

        com.apexcare.appointment.dto.StatusUpdateRequest statusReq = new com.apexcare.appointment.dto.StatusUpdateRequest();
        statusReq.setStatus(AppointmentStatus.IN_PROGRESS);
        statusReq.setNotes("Doctor started examination");

        AppointmentResponse updated = appointmentService.updateStatus(apptId, statusReq, principal);

        assertThat(updated.getStatus()).isEqualTo(AppointmentStatus.IN_PROGRESS);
    }
}
