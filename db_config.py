import mysql.connector
#function for database connection
def get_database_connection():

    # Database Connection Details
    connection = mysql.connector.connect(
        host="gateway01.ap-southeast-1.prod.aws.tidbcloud.com",
        user="21JH7PTb3oJ8HVq.root",
        password="CAjoxUBDULw5H29c",
        database="student_task_manager",
        port=4000
    )
    return connection

