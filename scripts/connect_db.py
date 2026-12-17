import os
from pathlib import Path

import psycopg
from dotenv import load_dotenv


# Load the .env file from the project root.
project_root = Path(__file__).resolve().parent.parent
load_dotenv(project_root / ".env")


def main():
    connection = None

    try:
        connection = psycopg.connect(
            host=os.getenv("DB_HOST"),
            port=os.getenv("DB_PORT", "5432"),
            dbname=os.getenv("DB_NAME"),
            user=os.getenv("DB_USER"),
            password=os.getenv("DB_PASSWORD"),
        )

        with connection.cursor() as cursor:
            cursor.execute(
                """
                SELECT u.username, COUNT(d.id) AS document_count
                FROM users AS u
                LEFT JOIN documents AS d ON d.user_id = u.id
                GROUP BY u.id, u.username
                ORDER BY document_count DESC, u.username;
                """
            )

            for username, document_count in cursor.fetchall():
                print(f"{username}: {document_count} documents")

    except psycopg.Error as error:
        print(f"Database connection or query failed: {error}")

    finally:
        if connection is not None:
            connection.close()
            print("Database connection closed.")


if __name__ == "__main__":
    main()