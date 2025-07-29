-- Insert sample users with different roles
INSERT INTO public.users (
    integration_id, 
    role, 
    email, 
    password, 
    name, 
    surname, 
    patronymic, 
    dob, 
    verified, 
    modified_at
) VALUES
-- Admin user
(
    1001,
    'ORGANIZATION',
    'admin@example.com',
    '$2a$10$xJwL5v5Jz5U5Z5U5Z5U5Ze', -- sample hashed password
    'ORGANIZATION',
    'System',
    'PATIENT',
    '1980-01-01',
    true,
    CURRENT_TIMESTAMP
),
-- Doctor 1
(
    2001,
    'DOCTOR',
    'dr.smith@example.com',
    '$2a$10$xJwL5v5Jz5U5Z5U5Z5U5Ze',
    'John',
    'Smith',
    'Robertovich',
    '1975-05-15',
    true,
    CURRENT_TIMESTAMP
),
-- Doctor 2
(
    2002,
    'DOCTOR',
    'dr.johnson@example.com',
    '$2a$10$xJwL5v5Jz5U5Z5U5Z5U5Ze',
    'Emily',
    'Johnson',
    'Williamovna',
    '1982-08-22',
    true,
    CURRENT_TIMESTAMP
),
-- Regular user 1
(
    3001,
    'PATIENT',
    'user1@example.com',
    '$2a$10$xJwL5v5Jz5U5Z5U5Z5U5Ze',
    'Michael',
    'Brown',
    'Alexandrovich',
    '1990-03-10',
    true,
    CURRENT_TIMESTAMP
),
-- Regular user 2
(
    3002,
    'PATIENT',
    'user2@example.com',
    '$2a$10$xJwL5v5Jz5U5Z5U5Z5U5Ze',
    'Sarah',
    'Wilson',
    'Dmitrievna',
    '1988-11-25',
    true,
    CURRENT_TIMESTAMP
),
-- Regular user 3 (not verified)
(
    3003,
    'PATIENT',
    'user3@example.com',
    '$2a$10$xJwL5v5Jz5U5Z5U5Z5U5Ze',
    'David',
    'Lee',
    'Sergeevich',
    '1995-07-18',
    false,
    CURRENT_TIMESTAMP
),
-- Another doctor
(
    2003,
    'DOCTOR',
    'dr.williams@example.com',
    '$2a$10$xJwL5v5Jz5U5Z5U5Z5U5Ze',
    'Robert',
    'Williams',
    'Petrovich',
    '1978-04-30',
    true,
    CURRENT_TIMESTAMP
);


-- Insert sample orders for user_id 1
INSERT INTO public.orders (integration_id, user_id, doctor_id, number, blank_count, created_date, modified_at)
VALUES 
    ('order-1-001', 1, 2, 'ORD-1001', 3, '2023-01-15 09:30:00+00', '2023-01-15 10:15:00+00'),
    ('order-1-002', 1, 3, 'ORD-1002', 1, '2023-02-20 14:45:00+00', NULL),
    ('order-1-003', 1, NULL, 'ORD-1003', 2, '2023-03-10 11:20:00+00', '2023-03-11 08:30:00+00');

-- Insert sample orders for user_id 2
INSERT INTO public.orders (integration_id, user_id, doctor_id, number, blank_count, created_date, modified_at)
VALUES 
    ('order-2-001', 2, 1, 'ORD-2001', 5, '2023-01-05 08:15:00+00', NULL),
    ('order-2-002', 2, 3, 'ORD-2002', 2, '2023-02-18 16:30:00+00', '2023-02-19 09:45:00+00'),
    ('order-2-003', 2, NULL, 'ORD-2003', 1, '2023-03-22 10:00:00+00', NULL),
    ('order-2-004', 2, 1, 'ORD-2004', 4, '2023-04-05 13:20:00+00', NULL);

-- Insert sample orders for user_id 3
INSERT INTO public.orders (integration_id, user_id, doctor_id, number, blank_count, created_date, modified_at)
VALUES 
    ('order-3-001', 3, 2, 'ORD-3001', 2, '2023-01-30 11:10:00+00', '2023-01-31 14:25:00+00'),
    ('order-3-002', 3, 1, 'ORD-3002', 3, '2023-02-14 09:45:00+00', NULL),
    ('order-3-003', 3, NULL, 'ORD-3003', 1, '2023-03-08 15:30:00+00', NULL),
    ('order-3-004', 3, 2, 'ORD-3004', 2, '2023-04-12 12:00:00+00', NULL),
    ('order-3-005', 3, 1, 'ORD-3005', 1, '2023-05-01 10:15:00+00', '2023-05-02 11:30:00+00');


-- Insert sample blanks for the orders
INSERT INTO public.blanks (order_id, integration_id, name, visit_date, file)
VALUES 
    (1, 'blank-1-001-1', 'Blood Test Form', '2023-01-16 10:00:00', 'blood_test_1.pdf'),
    (1, 'blank-1-001-2', 'Urine Analysis', '2023-01-16 10:15:00', 'urine_analysis_1.pdf'),
    (1, 'blank-1-001-3', 'Medical History', '2023-01-16 10:30:00', 'med_history_1.pdf'),
    (2, 'blank-1-002-1', 'X-Ray Request', '2023-02-21 09:00:00', 'xray_request_1.pdf'),
    (3, 'blank-1-003-1', 'MRI Scan Form', '2023-03-11 14:00:00', 'mri_form_1.pdf'),
    (3, 'blank-1-003-2', 'Consent Form', '2023-03-11 14:30:00', 'consent_form_1.pdf'),
    (4, 'blank-2-001-1', 'Comprehensive Blood Panel', '2023-01-06 08:30:00', 'blood_panel_2.pdf'),
    (4, 'blank-2-001-2', 'ECG Request', '2023-01-06 09:00:00', 'ecg_request_2.pdf'),
    (4, 'blank-2-001-3', 'Allergy Test', '2023-01-06 09:30:00', 'allergy_test_2.pdf'),
    (4, 'blank-2-001-4', 'Physical Exam', '2023-01-06 10:00:00', 'physical_exam_2.pdf'),
    (4, 'blank-2-001-5', 'Vaccination Record', '2023-01-06 10:30:00', 'vaccine_record_2.pdf'),
    (5, 'blank-2-002-1', 'Ultrasound Form', '2023-02-19 11:00:00', 'ultrasound_2.pdf'),
    (5, 'blank-2-002-2', 'Lab Requisition', '2023-02-19 11:30:00', 'lab_req_2.pdf'),
    (6, 'blank-2-003-1', 'Prescription Form', '2023-03-23 09:00:00', 'prescription_2.pdf'),
    (7, 'blank-2-004-1', 'Annual Checkup', '2023-04-06 10:00:00', 'annual_check_2.pdf'),
    (7, 'blank-2-004-2', 'Vision Test', '2023-04-06 10:30:00', 'vision_test_2.pdf'),
    (7, 'blank-2-004-3', 'Hearing Test', '2023-04-06 11:00:00', 'hearing_test_2.pdf'),
    (7, 'blank-2-004-4', 'Dental Exam', '2023-04-06 11:30:00', 'dental_exam_2.pdf'),
    (8, 'blank-3-001-1', 'CT Scan Request', '2023-01-31 13:00:00', 'ct_request_3.pdf'),
    (8, 'blank-3-001-2', 'Medical Questionnaire', '2023-01-31 13:30:00', 'med_questionnaire_3.pdf'),
    (9, 'blank-3-002-1', 'Blood Work', '2023-02-15 10:00:00', 'blood_work_3.pdf'),
    (9, 'blank-3-002-2', 'Stool Test', '2023-02-15 10:30:00', 'stool_test_3.pdf'),
    (9, 'blank-3-002-3', 'Referral Form', '2023-02-15 11:00:00', 'referral_3.pdf'),
    (10, 'blank-3-003-1', 'Follow-up Form', '2023-03-09 16:00:00', 'followup_3.pdf'),
    (11, 'blank-3-004-1', 'Physical Therapy', '2023-04-13 09:00:00', 'pt_request_3.pdf'),
    (11, 'blank-3-004-2', 'Exercise Prescription', '2023-04-13 09:30:00', 'exercise_rx_3.pdf'),
    (12, 'blank-3-005-1', 'Vaccination Consent', '2023-05-02 11:00:00', 'vaccine_consent_3.pdf');