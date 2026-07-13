from contextlib import contextmanager
import sqlite3
from enum import Enum

from faker.proxy import Faker


class Status(Enum):
    NEW = "new"
    IN_PROGRESS = "in progress"
    COMPLETED = "completed"


@contextmanager
def create_connection(file_name: str):
    connection = sqlite3.connect(file_name)
    yield connection
    connection.close()


def initialize_db():
    with open("sql_templates/initialize.sql", "r") as file:
        sql = file.read()

    with create_connection("goit-ds-hw-02.sqlite") as connection:
        cursor = connection.cursor()
        cursor.executescript(sql)
        connection.commit()


def get_random_entity_id_from_db(entity):
    sql = f"SELECT id FROM {entity} ORDER BY RANDOM() LIMIT 1;"

    with create_connection("goit-ds-hw-02.sqlite") as connection:
        cursor = connection.cursor()
        cursor.execute(sql)
        entity = cursor.fetchone()
        return entity[0]


def generate_statuses():
    return [(index, status.value) for index, status in enumerate(Status)]


def generate_users(count=100):
    fake = Faker()
    return [(index, fake.name(), fake.email()) for index in range(count)]


def generate_tasks(count=100):
    fake = Faker()
    return [
        (
            index,
            fake.catch_phrase(),
            fake.sentence(),
            get_random_entity_id_from_db("status"),
            get_random_entity_id_from_db("users"),
        )
        for index in range(count)
    ]


def insert_values(sql, values):
    with create_connection("goit-ds-hw-02.sqlite") as connection:
        cursor = connection.cursor()
        cursor.executemany(sql, values)
        connection.commit()


if __name__ == "__main__":
    initialize_db()

    with open("sql_templates/create_status.sql", "r") as file:
        query = file.read()
        insert_values(query, generate_statuses())

    with open("sql_templates/create_user.sql", "r") as file:
        query = file.read()
        insert_values(query, generate_users())

    with open("sql_templates/create_task.sql", "r") as file:
        query = file.read()
        insert_values(query, generate_tasks())
