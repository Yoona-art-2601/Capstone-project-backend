CREATE OR REPLACE VIEW low_stock_view AS
SELECT b.branch_id,
       b.branch_name,
       p.product_id,
       p.name AS product_name,
       p.category,
       bs.stock,
       bs.low_stock_threshold,
       bs.low_stock_threshold - bs.stock AS units_below_threshold
FROM branch_stock bs
JOIN branches b ON b.branch_id = bs.branch_id
JOIN products p ON p.product_id = bs.product_id
WHERE p.is_active = 1
  AND bs.stock <= bs.low_stock_threshold;
