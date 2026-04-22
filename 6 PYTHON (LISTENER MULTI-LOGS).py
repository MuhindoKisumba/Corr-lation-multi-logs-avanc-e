import psycopg2
import select

conn = psycopg2.connect(
    "dbname=gestion_ecole user=postgres password=mot_de_passe"
)

conn.set_isolation_level(0)
cur = conn.cursor()
cur.execute("LISTEN multi_attack;")

print(" Corrélation multi-logs active...")

while True:
    if select.select([conn], [], [], 5) == ([], [], []):
        continue

    conn.poll()

    while conn.notifies:
        notify = conn.notifies.pop(0)
        ip, user, score = notify.payload.split(",")

        print(f" ATTAQUE MULTI-ÉTAPES DETECTÉE")
        print(f"IP: {ip} | USER: {user} | SCORE: {score}")
