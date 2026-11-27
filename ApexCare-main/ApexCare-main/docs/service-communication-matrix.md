# Inter-Service OpenFeign Communication Matrix

| Consumer | Provider | Protocol | Endpoint | Fallback Handler |
|---|---|---|---|---|
| Appointment | Auth | REST/HTTP | `/api/auth/doctors` | Returns empty list |
| Appointment | Patient | REST/HTTP | `/api/patients/{id}` | Returns mock patient record |
| Billing | Appointment | REST/HTTP | `/api/appointments/{id}` | Returns pending billing draft |
