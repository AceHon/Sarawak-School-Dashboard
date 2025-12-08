from flask import Blueprint, render_template, jsonify
import sqlite3
import os

main = Blueprint('main', __name__)

def get_db_path():
    return os.path.join(os.path.dirname(os.path.dirname(__file__)), 'data', 'schools.db')

@main.route('/')
def index():
    return render_template('index.html')

@main.route('/api/schools')
def get_schools_with_ppd_and_location():
    conn = sqlite3.connect(get_db_path())
    conn.row_factory = sqlite3.Row
    cursor = conn.cursor()

    query = '''
    SELECT 
        s.school_id,
        s.school_name,
        s.school_type,
        s.ppd,
        s.latitude,
        s.longitude,
        COALESCE(lc.location_code, 'N/A') AS location_code
    FROM schools s
    LEFT JOIN school_location_codes lc ON s.school_id = lc.school_id
    WHERE s.latitude IS NOT NULL AND s.longitude IS NOT NULL
    '''

    schools = cursor.execute(query).fetchall()
    conn.close()
    return jsonify([dict(row) for row in schools])