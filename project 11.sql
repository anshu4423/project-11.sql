import sqlite3

database = 'database.sqlite'


conn = sqlite3.connect(database)
print("Opened database successfully")

import pandas as pd
tables = pd.read_sql("""SELECT *
                    FROM SQLITE_MASTER
                    WHERE TYPE ='TABLE';""",conn)
tables


matches= pd.read_sql("""SELECT *
                    FROM MATCH;""",conn)

matches.info()
