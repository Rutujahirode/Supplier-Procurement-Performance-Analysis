CREATE DATABASE supplier_db;
USE supplier_db;
SHOW TABLES;
SELECT * FROM supplier_performance LIMIT 5;

# Top 3 supplier
SELECT supplier_name, category,
       performance_score, effective_cost
FROM supplier_performance
ORDER BY performance_score DESC
LIMIT 3;

# Bottom 3 supplier
SELECT supplier_name, category,
       performance_score, effective_cost
FROM supplier_performance
ORDER BY performance_score ASC
LIMIT 3;

#Target Comparisonn
SELECT supplier_name, category,
       on_time_pct, rejection_rate,
       incident_rate, discount_pct
FROM supplier_performance
WHERE on_time_pct < on_time_delivery_target
   OR rejection_rate > max_rejection_rate
   OR incident_rate > max_incident_rate
   OR discount_pct < target_savings_pct;
   
#Cheap Price but High Effective Cost
SELECT supplier_name, category,
       avg_unit_price, effective_cost,
       freight_cost, claim_cost
FROM supplier_performance s
WHERE avg_unit_price < (
    SELECT AVG(avg_unit_price)
    FROM supplier_performance
    WHERE category = s.category
)
AND effective_cost > (
    SELECT AVG(effective_cost)
    FROM supplier_performance
    WHERE category = s.category
);

