from flask import Flask
import os

def create_app():
    project_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    app = Flask(
        __name__,
        template_folder=os.path.join(project_root, 'templates')
    )
    app.config['DATABASE'] = os.path.join(project_root, 'data', 'schools.db')
    from .routes import main
    app.register_blueprint(main)
    return app