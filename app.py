from flask import Flask, jsonify,request,render_template

app=Flask(__name__)

@app.route('/')
def home():
    return render_template('index.html')

@app.route('/data')
def data():
    sample_data = {
        "name": "John Doe",
        "age": 30,
        "city": "New York"
    }
    return jsonify(sample_data)

@app.route('/status')
def status():
    return jsonify({"status": "API is running smoothly!"})



if __name__ == '__main__':
    app.run(debug=True)