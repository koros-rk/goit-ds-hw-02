-- Отримати всі завдання певного користувача
SELECT u.id, fullname, email, title, description FROM `users` AS u
LEFT JOIN main.tasks t ON u.id = t.user_id
WHERE u.id = 1;

-- Вибрати завдання за певним статусом
SELECT t.id, t.title, t.description, s.name AS status
FROM tasks AS t LEFT JOIN status AS s ON t.status_id = s.id
WHERE s.name = 'new';

-- Оновити статус конкретного завдання.
UPDATE tasks
SET status_id = (SELECT id FROM status WHERE name = 'in progress')
WHERE id = 1;

-- Отримати список користувачів, які не мають жодного завдання.
SELECT * FROM users
WHERE id not in (SELECT user_id FROM tasks);

-- Додати нове завдання для конкретного користувача. Використайте INSERT для додавання нового завдання.
INSERT INTO tasks( title, description, user_id, status_id)
VALUES('task_title', 'task_description', (SELECT users.id FROM users WHERE email='juliapatton@example.net'), 0);

-- Отримати всі завдання, які ще не завершено. Виберіть завдання, чий статус не є 'завершено'.
SELECT t.id, t.title, t.description FROM tasks as t WHERE t.status_id != (SELECT id FROM status WHERE name = 'completed');

-- Видалити конкретне завдання. Використайте DELETE для видалення завдання за його id.
DELETE FROM tasks WHERE id = 1;

-- Знайти користувачів з певною електронною поштою. Використайте SELECT із умовою LIKE для фільтрації за електронною поштою.
SELECT * FROM users WHERE email='juliapatton@example.net' LIMIT 1;

-- Оновити ім'я користувача. Змініть ім'я користувача за допомогою UPDATE.
UPDATE users SET fullname = 'Julia Patton' WHERE id = 1;

-- Отримати кількість завдань для кожного статусу. Використайте SELECT, COUNT, GROUP BY для групування завдань за статусами.
SELECT status.name as task, COUNT(*) as count FROM tasks
LEFT JOIN status ON tasks.status_id = status.id
GROUP BY status_id;

-- Отримати завдання, які призначені користувачам з певною доменною частиною електронної пошти. Використайте SELECT з умовою LIKE в поєднанні з JOIN, щоб вибрати завдання, призначені користувачам, чия електронна пошта містить певний домен (наприклад, '%@example.com').
SELECT * FROM tasks
LEFT JOIN users on tasks.user_id = users.id
where users.email LIKE '%@example.com';

-- Отримати список завдань, що не мають опису. Виберіть завдання, у яких відсутній опис.
SELECT * FROM tasks WHERE description IS NULL;


-- Вибрати користувачів та їхні завдання, які є у статусі 'in progress'. Використайте INNER JOIN для отримання списку користувачів та їхніх завдань із певним статусом.
SELECT * FROM users
INNER JOIN tasks ON users.id = tasks.user_id
WHERE tasks.status_id = (SELECT id FROM status WHERE name = 'in progress');

-- Отримати користувачів та кількість їхніх завдань. Використайте LEFT JOIN та GROUP BY для вибору користувачів та підрахунку їхніх завдань.
SELECT users.id, users.fullname, COUNT(tasks.id) AS count FROM users
LEFT JOIN tasks ON users.id = tasks.user_id
GROUP BY users.id;