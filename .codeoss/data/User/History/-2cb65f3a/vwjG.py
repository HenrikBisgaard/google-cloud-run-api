import os
from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/')
def hello_world():
    """A simple endpoint that returns a welcome message."""
    return jsonify({"message": "Hello from your new API on Cloud Run!"})

if __name__ == "__main__":
    # This block is for local development.
    # When deployed, a production WSGI server like Gunicorn is used (see Dockerfile).
    app.run(debug=True, host='0.0.0.0', port=int(os.environ.get('PORT', 8080)))

