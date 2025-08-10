# app.py
from flask import Flask

# Create a Flask application instance
app = Flask(__name__)

# Define a route for the homepage
@app.route('/')
def hello_world():
    return 'Hello, World!'

# Run the application
if __name__ == '__main__':
    # Set debug to True for automatic reloading and helpful error pages
    app.run(debug=True)