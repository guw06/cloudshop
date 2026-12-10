import os

import psycopg2
import psycopg2.extras
from flask import Flask, abort, redirect, render_template, request, url_for

app = Flask(__name__)


def get_conn():
    # Все параметры берутся из переменных окружения (секреты не хранятся в коде)
    return psycopg2.connect(
        host=os.environ.get("DB_HOST", "db"),
        dbname=os.environ.get("DB_NAME", "cloudshop"),
        user=os.environ.get("DB_USER", "shop"),
        password=os.environ["DB_PASSWORD"],
    )


def query(sql, params=(), one=False):
    conn = get_conn()
    try:
        # "with conn" делает commit при успехе и rollback при ошибке
        with conn, conn.cursor(cursor_factory=psycopg2.extras.RealDictCursor) as cur:
            cur.execute(sql, params)
            if cur.description:
                return cur.fetchone() if one else cur.fetchall()
    finally:
        conn.close()


def form_data():
    return (
        request.form["name"].strip(),
        request.form.get("description", "").strip(),
        request.form.get("category", "").strip(),
        request.form.get("price") or 0,
        request.form.get("quantity") or 0,
    )


@app.route("/")
def index():
    q = request.args.get("q", "").strip()
    category = request.args.get("category", "").strip()
    like = f"%{q}%"
    products = query(
        """SELECT * FROM products
           WHERE (%s = '' OR name ILIKE %s OR description ILIKE %s)
             AND (%s = '' OR category = %s)
           ORDER BY id""",
        (q, like, like, category, category),
    )
    categories = query("SELECT DISTINCT category FROM products ORDER BY category")
    return render_template(
        "index.html", products=products, categories=categories, q=q, selected=category
    )


@app.route("/product/<int:product_id>")
def product(product_id):
    item = query("SELECT * FROM products WHERE id = %s", (product_id,), one=True)
    if item is None:
        abort(404)
    return render_template("product.html", p=item)


@app.route("/add", methods=["GET", "POST"])
def add():
    if request.method == "POST":
        query(
            """INSERT INTO products (name, description, category, price, quantity)
               VALUES (%s, %s, %s, %s, %s)""",
            form_data(),
        )
        return redirect(url_for("index"))
    return render_template("add.html", p=None)


@app.route("/edit/<int:product_id>", methods=["GET", "POST"])
def edit(product_id):
    item = query("SELECT * FROM products WHERE id = %s", (product_id,), one=True)
    if item is None:
        abort(404)
    if request.method == "POST":
        query(
            """UPDATE products
               SET name=%s, description=%s, category=%s, price=%s, quantity=%s
               WHERE id=%s""",
            form_data() + (product_id,),
        )
        return redirect(url_for("product", product_id=product_id))
    return render_template("add.html", p=item)


@app.route("/delete/<int:product_id>", methods=["POST"])
def delete(product_id):
    query("DELETE FROM products WHERE id = %s", (product_id,))
    return redirect(url_for("index"))


@app.route("/health")
def health():
    return {"status": "ok"}


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
