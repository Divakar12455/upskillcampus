from flask import Flask, render_template, request, redirect, url_for, flash
import pymysql
from datetime import date

app = Flask(__name__)
app.secret_key = "attendance_secret_key"

# Database Connection
db = pymysql.connect(
    host="localhost",
    user="root",
    password="your_password",
    database="attendance_db"
)

# Home Page
@app.route('/')
def index():
    return render_template('index.html')

# View Employees
@app.route('/employees')
def employees():
    cursor = db.cursor()
    cursor.execute("SELECT * FROM employees")
    data = cursor.fetchall()
    return render_template('employees.html', employees=data)

# Add Employee
@app.route('/add_employee', methods=['GET', 'POST'])
def add_employee():
    if request.method == 'POST':
        name = request.form['name']
        email = request.form['email']
        phone = request.form['phone']
        department = request.form['department']
        designation = request.form['designation']

        cursor = db.cursor()

        sql = """
        INSERT INTO employees
        (employee_name,email,phone,department,designation,joining_date)
        VALUES(%s,%s,%s,%s,%s,CURDATE())
        """

        cursor.execute(sql, (name, email, phone, department, designation))
        db.commit()

        flash("Employee Added Successfully!")
        return redirect(url_for('employees'))

    return render_template('add_employee.html')

# Mark Attendance
@app.route('/attendance', methods=['GET', 'POST'])
def attendance():

    cursor = db.cursor()

    if request.method == 'POST':

        employee_id = request.form['employee_id']
        status = request.form['status']

        sql = """
        INSERT INTO attendance
        (employee_id,attendance_date,status)
        VALUES(%s,%s,%s)
        """

        cursor.execute(sql, (employee_id, date.today(), status))
        db.commit()

        flash("Attendance Marked Successfully!")

    cursor.execute("SELECT * FROM employees")
    employees = cursor.fetchall()

    return render_template("attendance.html", employees=employees)

# Attendance Report
@app.route('/report')
def report():

    cursor = db.cursor()

    sql = """
    SELECT
    attendance.attendance_id,
    employees.employee_name,
    attendance.attendance_date,
    attendance.status
    FROM attendance
    JOIN employees
    ON attendance.employee_id = employees.employee_id
    ORDER BY attendance.attendance_date DESC
    """

    cursor.execute(sql)

    records = cursor.fetchall()

    return render_template("report.html", records=records)

# Delete Employee
@app.route('/delete/<int:id>')
def delete(id):

    cursor = db.cursor()

    cursor.execute(
        "DELETE FROM employees WHERE employee_id=%s",
        (id,)
    )

    db.commit()

    flash("Employee Deleted Successfully!")

    return redirect(url_for('employees'))

# Run Application
if __name__ == "__main__":
    app.run(debug=True)
