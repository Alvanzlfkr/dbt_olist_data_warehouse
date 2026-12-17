Welcome to your new dbt project!

### 1. Profile.yml

Pada profile.example.yml ganti nama file menjadi profile.yml dan sesuaikan isi dengan database anda

```bash
dbt_class:
target: dev
outputs:
dev:
type: postgres
host: localhost
user: postgres
password: YOUR_PASSWORD         # isi sesuai dengan password database anda
port: 5432
dbname: YOUR_DATABASE           # isi sesuai dengan nama database anda)
schema: analytics               # isi sesuai seperti schema yang ada pada database
threads: 4
```

Apabila terjadi error maka cek pada bagian profiles.yml dan sesuaikan seperti diatas

### 2. Run dbt debug

Jalankan dbt debug untuk memastikan koneksi ke database berhasil

```bash
dbt debug                   # expect: "All checks passed!"
dbt run --select my_first_model
```

### 3. Module 03 — seeds, sources, layers & materializations

```bash
dbt seed                                       # load rating_descriptions.csv
dbt run --select staging                       # stg_* views (1:1 with sources)
dbt run --select intermediate                  # int_* views (joins & rollups)
dbt run --select dim_customers                  # dimension tables
dbt run --select fct_orders                  # incremental: full build (~51k rows)
dbt run --select fct_orders                  # incremental: delta only (INSERT 0 0)
```

### 4. Error Module

```bash
dbt run --select fct_orders --full-refresh          # Untuk merefresh tabel fct_orders
dbt run --full-refresh                              # Untuk merefresh semua tabel
```

### 5. Module 05 — trust: tests, history, docs

```bash
dbt test                          # generic + singular tests
dbt snapshot                      # SCD Type 2 history of customer.last_update
dbt build                         # run all model
dbt build --select +fct_orders      # run + test the model and everything upstream
dbt docs generate                   # generate docs dbt
dbt docs serve                      # running serve and show dbt docs in http://localhost:8080
```

### Using the starter project

Try running the following commands:

- dbt run

### Resources:

- Learn more about dbt [in the docs](https://docs.getdbt.com/docs/introduction)
- Check out [Discourse](https://discourse.getdbt.com/) for commonly asked questions and answers
- Join the [chat](https://community.getdbt.com/) on Slack for live discussions and support
- Find [dbt events](https://events.getdbt.com) near you
- Check out [the blog](https://blog.getdbt.com/) for the latest news on dbt's development and best practices

```

```
