# 保險保單與理賠資料庫查詢專案

## 專案介紹

本專案為個人 SQL 學習作品，使用模擬保險資料
練習資料庫設計、資料查詢、統計報表與基礎資料移轉。

## 使用工具

- MariaDB（MySQL 語法）
- phpMyAdmin
- SQL

## 資料表設計

| 資料表 | 用途 |
|---|---|
| customers | 保戶資料 |
| products | 保險商品資料 |
| policies | 保單資料 |
| claims | 理賠案件資料 |
| claims_new | 資料移轉練習 |

## 實作內容

- 使用 SELECT、WHERE 進行基礎資料查詢
- 使用 CASE WHEN 轉換狀態顯示
- 使用 INNER JOIN、LEFT JOIN 進行關聯查詢
- 使用 IS NULL 判斷空值
- 使用 GROUP BY、COUNT、SUM 進行分類統計
- 模擬資料移轉及核對資料正確性

## 資料移轉核對結果

| 檢查項目 | 結果 |
|---|---|
| 移轉前後資料筆數 | 皆為 8 筆 |
| 移轉前後申請總金額 | 皆為 305,000 元 |
| 漏轉案件 | 0 筆 |
| 申請金額差異 | 0 筆 |

## 檔案說明

- insurance_db.sql：資料庫結構與模擬資料
- queries.sql：SQL 查詢與資料移轉練習
- PDF 作品集：專案介紹及實際操作截圖

## 使用方式

1. 在 phpMyAdmin 建立 insurance_db 資料庫。
2. 匯入 insurance_db.sql。
3. 參考 queries.sql 執行各項查詢。

## 學習心得

透過本專案學習關聯式資料庫、SQL 基礎查詢、
資料統計及資料移轉核對。

目前撰寫 SQL 時仍會參考相關資料及 AI 工具，
並透過實際操作確認查詢結果。

本專案皆使用模擬資料，僅供個人學習與作品展示。
