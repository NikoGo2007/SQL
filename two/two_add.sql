INSERT INTO departments (name, budget, active) VALUES
('Разработка', 5000000.00, true),
('Тестирование', 1500000.00, true),
('Аналитика', 1200000.00, true),
('Дизайн', 800000.00, true),
('Маркетинг', 2000000.00, true),
('Техническая поддержка', 900000.00, false); -- Неактивный отдел

INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES
('Иван', 'Петров', 'i.petrov@company.com', 120000.00, 1, '2023-01-15'),
('Мария', 'Сидорова', 'm.sidorova@company.com', 95000.00, 2, '2023-02-20'),
('Алексей', 'Козлов', 'a.kozlov@company.com', 110000.00, 1, '2023-03-10'),
('Елена', 'Фёдорова', 'e.fedorova@company.com', 130000.00, 3, '2023-01-28'),
('Дмитрий', 'Иванов', 'd.ivanov@company.com', 85000.00, 4, '2023-03-05'),
('Ольга', 'Смирнова', 'o.smirnova@company.com', 105000.00, 1, '2023-04-12'),
('Сергей', 'Васильев', 's.vasiliev@company.com', 88000.00, 2, '2023-05-18');

INSERT INTO projects (code, name, start_date, end_date) VALUES
('WEB-001', 'Разработка корпоративного портала', '2024-01-10', '2024-06-30'),
('MOB-002', 'Мобильное приложение для клиентов', '2024-02-01', '2024-08-15'),
('API-003', 'REST API для интеграции с партнерами', '2024-03-01', '2024-05-20'),
('DES-004', 'Ребрендинг компании', '2024-01-20', '2024-03-31'),
('INF-005', 'Обновление IT-инфраструктуры', '2024-02-15', NULL), -- Бессрочный проект
('SEC-006', 'Повышение безопасности системы', '2024-03-10', '2024-09-30');

INSERT INTO employee_contacts (employee_id, phone, address, city) VALUES
(1, '+7-915-123-45-67', 'ул. Ленина, д. 25, кв. 14', 'Москва'),
(2, '+7-916-987-65-43', 'пр. Мира, д. 12, кв. 89', 'Москва'),
(3, '+7-925-555-44-33', 'ул. Пушкина, д. 8, кв. 32', 'Москва'),
(4, '+7-903-777-88-99', 'б-р Космонавтов, д. 15, кв. 7', 'Москва'),
(5, '+7-916-222-33-44', 'ул. Гагарина, д. 33, кв. 21', 'Москва'),
(6, '+7-926-111-22-33', 'ул. Садовая, д. 5, кв. 44', 'Санкт-Петербург'), -- Сотрудник не в Москве
(7, '+7-915-444-55-66', 'пр. Вернадского, д. 18, кв. 12', 'Москва');

-- NEGATIVE

-- Попытка создать отдел с отрицательным бюджетом (должно вызвать ошибку)
INSERT INTO departments (name, budget, active) VALUES
('Новый отдел', -100000.00, true);

-- Попытка создать два отдела с одинаковым названием (должно вызвать ошибку)
INSERT INTO departments (name, budget, active) VALUES
('Разработка', 1000000.00, true);

-- Попытка создать отдел без названия (должно вызвать ошибку)
INSERT INTO departments (name, budget, active) VALUES
(NULL, 1000000.00, true);

-- Попытка нанять сотрудника с отрицательной зарплатой (должно вызвать ошибку)
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES
('Петр', 'Негативный', 'negative@company.com', -50000.00, 1);

-- Попытка нанять сотрудника с уже существующим email (должно вызвать ошибку)
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES
('Дубликат', 'Сотрудник', 'i.petrov@company.com', 80000.00, 2);

-- Попытка нанять сотрудника без имени (должно вызвать ошибку)
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES
(NULL, 'Фамилия', 'noname@company.com', 80000.00, 1);

-- Попытка нанять сотрудника без фамилии (должно вызвать ошибку)
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES
('Имя', NULL, 'nolastname@company.com', 80000.00, 1);

-- Попытка нанять сотрудника с нулевой зарплатой (должно вызвать ошибку)
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES
('Зарплата', 'Нулевая', 'zero@company.com', 0.00, 1);

-- Попытка нанять сотрудника в несуществующий отдел (должно вызвать ошибку при наличии FK)
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES
('Несуществующий', 'Отдел', 'nodept@company.com', 80000.00, 999);

-- Попытка создать проект с датой окончания раньше даты начала (должно вызвать ошибку)
INSERT INTO projects (code, name, start_date, end_date) VALUES
('ERR-007', 'Некорректный проект', '2024-05-01', '2024-04-01');

-- Попытка создать проект без названия (должно вызвать ошибку)
INSERT INTO projects (code, name, start_date, end_date) VALUES
('NON-008', NULL, '2024-05-01', '2024-06-01');

-- Попытка создать проект с дублирующимся кодом (должно вызвать ошибку)
INSERT INTO projects (code, name, start_date, end_date) VALUES
('WEB-001', 'Дубликат проекта', '2024-05-01', '2024-06-01');

-- Попытка создать проект с кодом длиннее 10 символов (должно вызвать ошибку, если есть ограничение длины)
INSERT INTO projects (code, name, start_date, end_date) VALUES
('VERY-LONG-CODE-123', 'Проект с длинным кодом', '2024-05-01', '2024-06-01');

-- Попытка создать две контактные записи для одного сотрудника (должно вызвать ошибку)
INSERT INTO employee_contacts (employee_id, phone, address, city) VALUES
(1, '+7-999-999-99-99', 'Новый адрес', 'Москва');

-- Попытка создать контактную запись для несуществующего сотрудника (должно вызвать ошибку при наличии FK)
INSERT INTO employee_contacts (employee_id, phone, address, city) VALUES
(999, '+7-999-999-99-99', 'Несуществующий адрес', 'Москва');