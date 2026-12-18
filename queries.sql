-- 專案名稱：保險保單與理賠資料庫查詢專案
-- 使用資料庫：MariaDB
-- 操作工具：phpMyAdmin
-- 專案用途：SQL 基礎查詢與資料移轉練習

USE insurance_db;

-- 1. 查詢所有保戶資料
SELECT *
FROM customers;

-- 2. 查詢上架中的保險商品
SELECT *
FROM products
WHERE status = 1;

-- 3. 查詢有效保單
SELECT *
FROM policies
WHERE policy_status = 1;

-- 4. 查詢待處理的理賠案件
SELECT claim_no, claim_amount, claim_status
FROM claims
WHERE claim_status IN (0, 1)
ORDER BY claim_amount DESC;

-- 5. 顯示商品的中文狀態
SELECT
    product_name,
    premium,
    CASE
        WHEN status = 1 THEN '上架中'
        WHEN status = 0 THEN '已下架'
        ELSE '未知'
    END AS 商品狀態
FROM products;

-- 6. 查詢尚未填入核准金額的理賠案件
SELECT *
FROM claims
WHERE approved_amount IS NULL;

-- 7. 查詢已填入核准金額的理賠案件
SELECT *
FROM claims
WHERE approved_amount IS NOT NULL;

-- 8. 查詢有效保單與保戶姓名
SELECT
    c.name,
    p.policy_no,
    p.premium
FROM customers AS c
INNER JOIN policies AS p
    ON c.customer_id = p.customer_id
WHERE p.policy_status = 1;

-- 9. 查詢尚未購買保單的保戶
SELECT
    c.customer_id,
    c.name
FROM customers AS c
LEFT JOIN policies AS p
    ON c.customer_id = p.customer_id
WHERE p.policy_id IS NULL;

-- 10. 查詢保戶購買的有效保險商品
SELECT
    c.name,
    pr.product_name,
    p.premium
FROM policies AS p
INNER JOIN customers AS c
    ON p.customer_id = c.customer_id
INNER JOIN products AS pr
    ON p.product_id = pr.product_id
WHERE p.policy_status = 1;

-- 11. 統計保戶總人數
SELECT COUNT(*) AS 保戶總人數
FROM customers;

-- 12. 統計有效保單總數及總保費
SELECT
    COUNT(*) AS 有效保單數量,
    SUM(premium) AS 保費總金額
FROM policies
WHERE policy_status = 1;

-- 13. 統計各理賠狀態的案件數量
SELECT
    claim_status,
    COUNT(*) AS 案件數量
FROM claims
GROUP BY claim_status
ORDER BY claim_status;

-- 14. 統計各理賠類型的案件數量及申請總金額
SELECT
    claim_type AS 理賠類型,
    COUNT(*) AS 案件數量,
    SUM(claim_amount) AS 申請總金額
FROM claims
GROUP BY claim_type
ORDER BY 申請總金額 DESC;

-- 15. 建立新理賠資料表並移轉資料
-- CREATE TABLE claims_new LIKE claims;

-- INSERT INTO claims_new
-- SELECT * FROM claims;

-- 16. 核對資料筆數
SELECT COUNT(*) AS 舊表筆數
FROM claims;

SELECT COUNT(*) AS 新表筆數
FROM claims_new;

-- 17. 核對申請總金額
SELECT SUM(claim_amount) AS 舊表總金額
FROM claims;

SELECT SUM(claim_amount) AS 新表總金額
FROM claims_new;

-- 18. 檢查新資料表是否有遺漏案件
SELECT a.claim_no
FROM claims AS a
LEFT JOIN claims_new AS b
    ON a.claim_no = b.claim_no
WHERE b.claim_no IS NULL;

-- 19. 檢查移轉前後的申請金額差異
SELECT a.claim_no
FROM claims AS a
INNER JOIN claims_new AS b
    ON a.claim_no = b.claim_no
WHERE a.claim_amount <> b.claim_amount;

