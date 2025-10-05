from flask import Flask, render_template, request, redirect, url_for
from conexion import create_connection

app = Flask(__name__, static_folder='static')

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/mision')
def mision():
    return render_template('mision.html')

@app.route('/vision')
def vision():
    return render_template('vision.html')

@app.route('/listasedes')
def listado_sedes():
    conn = create_connection()
    if conn is None:
        return render_template('listasedes.html', error="No se pudo conectar a la base de datos")
    
    cursor = conn.cursor(dictionary=True)
    cursor.execute("""
        SELECT s.IdSede, s.nombresede, s.direccion, 
               c.IdCiudad, c.nombreciudad
        FROM sedes s
        LEFT JOIN ciudades c ON s.IdCiudad = c.IdCiudad
    """)
    sedes = cursor.fetchall()
    cursor.close()
    conn.close()
    return render_template('listasedes.html', sedes=sedes)

@app.route('/sedes', methods=['GET', 'POST'])
def sedes():
    conn = create_connection()
    if conn is None:
        return render_template('sedes.html', error="No se pudo conectar a la base de datos")
    
    cursor = conn.cursor(dictionary=True)

    if request.method == 'POST':
        nombresede = request.form['nombresede']
        direccion = request.form['direccion']
        IdCiudad = request.form['IdCiudad']

        try:
            cursor.execute("""
                INSERT INTO sedes (nombresede, direccion, IdCiudad) 
                VALUES (%s, %s, %s)
            """, (nombresede, direccion, IdCiudad))
            conn.commit()
            return redirect(url_for('listado_sedes'))
        except Exception as e:
            print(" Error al insertar:", e)
            return render_template('sedes.html', error=f"Error al agregar la sede: {str(e)}")

    cursor.execute("SELECT IdCiudad, nombreciudad, departamento, pais FROM ciudades")
    ciudades = cursor.fetchall()

    cursor.close()
    conn.close()
    return render_template('sedes.html', ciudades=ciudades)

@app.route('/editar_sede/<int:id>', methods=['GET', 'POST'])
def editar_sede(id):
    conn = create_connection()
    if conn is None:
        return render_template('sedes.html', error="No se pudo conectar a la base de datos")
    
    cursor = conn.cursor(dictionary=True)

    if request.method == 'POST':
        nombresede = request.form['nombresede']
        direccion = request.form['direccion']
        IdCiudad = request.form['IdCiudad']

        try:
            cursor.execute("""
                UPDATE sedes 
                SET nombresede=%s, direccion=%s, IdCiudad=%s 
                WHERE IdSede=%s
            """, (nombresede, direccion, IdCiudad, id))
            conn.commit()
            return redirect(url_for('listado_sedes'))
        except Exception as e:
            print(" Error al actualizar:", e)
            return render_template('sedes.html', error=f"Error al actualizar la sede: {str(e)}")

    cursor.execute("SELECT * FROM sedes WHERE IdSede = %s", (id,))
    sede = cursor.fetchone()
    cursor.execute("SELECT IdCiudad, nombreciudad, departamento, pais FROM ciudades")
    ciudades = cursor.fetchall()

    cursor.close()
    conn.close()
    return render_template('sedes.html', sede=sede, ciudades=ciudades)

@app.route('/eliminar_sede/<int:id>', methods=['POST'])
def eliminar_sede(id):
    conn = create_connection()
    if conn is None:
        return render_template('listasedes.html', error="No se pudo conectar a la base de datos")
    
    cursor = conn.cursor()
    try:
        cursor.execute("DELETE FROM sedes WHERE IdSede=%s", (id,))
        conn.commit()
    except Exception as e:
        print(" Error al eliminar:", e)
        return render_template('listasedes.html', error=f"Error al eliminar la sede: {str(e)}")
    
    cursor.close()
    conn.close()
    return redirect(url_for('listado_sedes'))

@app.route('/ciudades', methods=['GET', 'POST'])
def ciudades():
    conn = create_connection()
    if conn is None:
        return render_template('ciudades.html', error="No se pudo conectar a la base de datos")
    
    cursor = conn.cursor(dictionary=True)

    if request.method == 'POST':
        nombreciudad = request.form['nombreciudad']
        departamento = request.form['departamento']
        pais = request.form['pais']

        try:
            cursor.execute("""
                INSERT INTO ciudades (nombreciudad, departamento, pais) 
                VALUES (%s, %s, %s)
            """, (nombreciudad, departamento, pais))
            conn.commit()
        except Exception as e:
            print(f" Error al insertar ciudad: {e}")
            return render_template('ciudades.html', error=f"Error al agregar la ciudad: {str(e)}")

    cursor.execute("SELECT * FROM ciudades")
    lista_ciudades = cursor.fetchall()

    cursor.close()
    conn.close()
    return render_template('ciudades.html', ciudades=lista_ciudades)

if __name__ == '__main__':
    app.run(debug=True)