import pymysql
from pymongo import MongoClient
from datetime import date

def convertir_valores(obj):
    for key in obj:
        # Convertir Decimales
        if str(type(obj[key])) == "<class 'decimal.Decimal'>":
            obj[key] = float(obj[key])

        # Convertir fechas
        elif isinstance(obj[key], date):
            obj[key] = obj[key].isoformat()

    return obj

try:
    print("Conectando a MySQL...")
    
    mysql_conn = pymysql.connect(
        host="host.docker.internal",
        user="root",
        password="root",
        database="TiendaMonolitica"
    )

    cursor = mysql_conn.cursor(pymysql.cursors.DictCursor)

    print("Conectando a Mongo...")

    ventas_db = MongoClient("mongodb://host.docker.internal:27017").ventas
    articulos_db = MongoClient("mongodb://host.docker.internal:27018").articulos
    compras_db = MongoClient("mongodb://host.docker.internal:27019").compras

    # ================= CLIENTES =================
    print("Migrando CLIENTES...")
    cursor.execute("SELECT * FROM Clientes")
    for row in cursor.fetchall():
        ventas_db.clientes.insert_one(convertir_valores(row))

    # ================= EMPLEADOS =================
    print("Migrando EMPLEADOS...")
    cursor.execute("SELECT * FROM Empleados")
    for row in cursor.fetchall():
        ventas_db.empleados.insert_one(convertir_valores(row))

    # ================= ARTICULOS =================
    print("Migrando ARTICULOS...")
    cursor.execute("SELECT * FROM Articulos")
    for row in cursor.fetchall():
        articulos_db.articulos.insert_one(convertir_valores(row))

    # ================= PROVEEDORES =================
    print("Migrando PROVEEDORES...")
    cursor.execute("SELECT * FROM Proveedores")
    for row in cursor.fetchall():
        articulos_db.proveedores.insert_one(convertir_valores(row))

    # ================= VENTAS =================
    print("Migrando VENTAS...")
    cursor.execute("SELECT * FROM Ventas")
    for row in cursor.fetchall():
        ventas_db.ventas.insert_one(convertir_valores(row))

    # ================= DETALLE VENTAS =================
    print("Migrando DETALLE VENTAS...")
    cursor.execute("SELECT * FROM DetalleVentas")
    for row in cursor.fetchall():
        ventas_db.detalleVentas.insert_one(convertir_valores(row))

    # ================= COMPRAS =================
    print("Migrando COMPRAS...")
    cursor.execute("SELECT * FROM Compras")
    for row in cursor.fetchall():
        compras_db.compras.insert_one(convertir_valores(row))

    # ================= DETALLE COMPRAS =================
    print("Migrando DETALLE COMPRAS...")
    cursor.execute("SELECT * FROM DetalleCompras")
    for row in cursor.fetchall():
        compras_db.detalleCompras.insert_one(convertir_valores(row))

    print("MIGRACIÓN COMPLETA EXITOSA")

except Exception as e:
    print("ERROR DURANTE LA MIGRACIÓN:")
    print(e)