import psycopg2
import logging
import sys

logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s',
    handlers=[
        logging.FileHandler("etl_job.log"),
        logging.StreamHandler(sys.stdout),
        ]

)

DB_CONFIG = {
    'dbname': 'postgres',
    'user': 'postgres',
    'password': 'Fallout4',
    'host': 'localhost',
    'port': '5433'
}

def run_nightly_import():
    conn = None
    try:
        logging.info("tarting Nightly Batch Import: Staging -> Production")

        conn = psycopg2.connect(**DB_CONFIG)
        cur = conn.cursor()

        logging.info("Fetching data from staging_sales_data...")
        cur.execute("SELECT transaction_id, customer_id, product_id, sale_date, amount, region FROM staging_sales_data")
        rows = cur.fetchall()

        logging.info(f"Fetched {len(rows)} rows to process.")

        success_count = 0

        for row in rows:
            trans_id, cust_id, sku, date, amt, reg = row

            cleaned_sku = sku.strip() if sku else None

            try:
                insert_query = """
                    INSERT INTO sales_data 
                    (transaction_id, customer_id, product_id, sale_date, amount, region)
                    VALUES (%s, %s, %s, %s, %s, %s)"""
                
                cur.execute(insert_query, (trans_id, cust_id, cleaned_sku, date, amt, reg))
                success_count += 1

            except Exception as e:
                logging.error(f"CRITICAL FAILURE processing Transaction {trans_id}")
                logging.error(f"Error Details: {e}")
                conn.rollback() 
                raise e
            
        conn.commit()
        logging.info(f"Job Completed Successfully. Processed {success_count} rows.")
    
    except psycopg2.Error as db_err:
        logging.error("Database error occurred.")
        logging.error(f"Error Details: {db_err}")

    except Exception as e:
        logging.critical("batch job aborted unexpectedly.")

    finally:   
        if conn:
            conn.close()
            logging.info("Database connection closed.")

if __name__ == "__main__":
    run_nightly_import()