import os
from flask import Flask, render_template, request
import mysql.connector
from mysql.connector import Error

app = Flask(__name__)

def get_connection():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST", "localhost"),
        port=int(os.getenv("DB_PORT", "3306")),
        user=os.getenv("DB_USER", "root"),
        password=os.getenv("DB_PASSWORD", ""),
        database=os.getenv("DB_NAME", "manufatura_digital"),
        charset="utf8mb4"
    )

def load_dashboard(search="", module=""):
    connection = get_connection()
    try:
        cursor = connection.cursor(dictionary=True)

        cursor.execute("""
            SELECT
                COUNT(*) AS total,
                COUNT(DISTINCT modulo_shield) AS modules,
                COUNT(DISTINCT subsistema) AS subsystems,
                SUM(CASE WHEN modulo_shield = 'vago' THEN 1 ELSE 0 END) AS vacant
            FROM mapeamento_hardware
        """)
        stats = cursor.fetchone()

        cursor.execute("""
            SELECT modulo_shield, COUNT(*) AS quantidade
            FROM mapeamento_hardware
            GROUP BY modulo_shield
            ORDER BY quantidade DESC, modulo_shield
        """)
        module_data = cursor.fetchall()

        sql = """
            SELECT id, modulo_shield, subsistema, pino_shield, pino_esp32,
                   numero_pino, tipo_sinal, funcao_projeto, observacoes
            FROM mapeamento_hardware
            WHERE 1=1
        """
        params = []
        if search:
            sql += """ AND (
                modulo_shield LIKE %s OR subsistema LIKE %s OR
                pino_shield LIKE %s OR pino_esp32 LIKE %s OR
                tipo_sinal LIKE %s OR funcao_projeto LIKE %s OR
                observacoes LIKE %s
            )"""
            term = f"%{search}%"
            params.extend([term] * 7)
        if module:
            sql += " AND modulo_shield = %s"
            params.append(module)
        sql += " ORDER BY id"

        cursor.execute(sql, params)
        records = cursor.fetchall()

        cursor.execute("""
            SELECT DISTINCT modulo_shield
            FROM mapeamento_hardware
            ORDER BY modulo_shield
        """)
        modules = [row["modulo_shield"] for row in cursor.fetchall()]

        return stats, module_data, records, modules
    finally:
        cursor.close()
        connection.close()

@app.route("/")
def index():
    search = request.args.get("q", "").strip()
    module = request.args.get("module", "").strip()
    try:
        stats, module_data, records, modules = load_dashboard(search, module)
        return render_template(
            "index.html",
            stats=stats,
            module_data=module_data,
            records=records,
            modules=modules,
            search=search,
            selected_module=module,
            db_error=None
        )
    except Error as error:
        return render_template(
            "index.html",
            stats=None,
            module_data=[],
            records=[],
            modules=[],
            search=search,
            selected_module=module,
            db_error=str(error)
        ), 500

if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000, debug=True)
