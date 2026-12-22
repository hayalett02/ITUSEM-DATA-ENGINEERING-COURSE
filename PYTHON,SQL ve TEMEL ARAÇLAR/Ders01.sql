-- Databricks notebook source
-- tabloları listele
SHOW TABLES IN samples.bakehouse

-- COMMAND ----------

-- MAGIC %md
-- MAGIC açıklamalar

-- COMMAND ----------

SELECT * 
FROM samples.bakehouse.sales_transactions

-- COMMAND ----------

SELECT customerID, dateTime, totalPrice
FROM samples.bakehouse.sales_transactions

-- COMMAND ----------

-- filtreleme 
SELECT customerID, dateTime, totalPrice
FROM samples.bakehouse.sales_transactions
WHERE totalPrice > 50
LIMIT 15
-- limit ilk 15 kayıt gösterir

-- COMMAND ----------

SELECT customerID, dateTime, totalPrice
FROM samples.bakehouse.sales_transactions
WHERE totalPrice > 50
ORDER BY totalPrice DESC
LIMIT 15

-- COMMAND ----------

-- AND OR NOT
SELECT customerID, dateTime, totalPrice
FROM samples.bakehouse.sales_transactions
WHERE (totalPrice > 50 AND customerID IS NOT NULL) OR dateTime IS NULL
LIMIT 15
--NULL

-- COMMAND ----------

SELECT customerID, dateTime, totalPrice
FROM samples.bakehouse.sales_transactions
WHERE dateTime > timestamp '2024-01-01 00:00:00' AND dateTime < '2025-01-01 00:00:00'
ORDER BY dateTime DESC
LIMIT 15

-- COMMAND ----------

SELECT c.first_name, t.dateTime, t.totalPrice
FROM samples.bakehouse.sales_transactions AS t
JOIN samples.bakehouse.sales_customers AS c ON t.customerID = c.customerID
LIMIT 10


-- COMMAND ----------

-- Group BY
select customerID, 
        count(*) AS toplam_islem,
        sum(totalPrice) AS toplam_tutar
from samples.bakehouse.sales_transactions
group by customerID 
order by toplam_islem desc
limit 10

-- COMMAND ----------

select 
        count(*) AS toplam_islem,
        sum(totalPrice) AS toplam_tutar
from samples.bakehouse.sales_transactions
where dateTime > timestamp '2024-01-01 00:00:00' AND dateTime < '2025-01-01 00:00:00'

-- COMMAND ----------

select c.country, 
        count(*) AS toplam_islem,
        sum(totalPrice) AS toplam_tutar
from samples.bakehouse.sales_transactions as t
join samples.bakehouse.sales_customers as c ON c.customerID = t.customerID
group by c.country
order by toplam_islem desc
limit 10

-- COMMAND ----------

-- alt sorgu
select *
from samples.bakehouse.sales_transactions as t
where t.totalPrice > (
    select avg(totalPrice) 
    from samples.bakehouse.sales_transactions
)
order by totalPrice desc
limit 10


-- COMMAND ----------

select avg(totalPrice) 
    from samples.bakehouse.sales_transactions

-- COMMAND ----------

select distinct customerID
from samples.bakehouse.sales_transactions

-- COMMAND ----------

select c.country, 
        count(*) AS toplam_islem,
        sum(totalPrice) AS toplam_tutar
from samples.bakehouse.sales_transactions as t
join samples.bakehouse.sales_customers as c ON c.customerID = t.customerID
group by c.country
having toplam_islem > 1200
order by toplam_islem desc
limit 10

-- COMMAND ----------

select  customerID, 
        totalPrice,
        case
          when totalPrice > 100 then 'High'
          when totalPrice > 50 then 'Medium'
          else 'Low'
        end as totalPriceCategory
from samples.bakehouse.sales_transactions


-- COMMAND ----------

-- hiç sipraiş vermeyen öüsteriler
select *
from samples.bakehouse.sales_customers
where customerID not in (
    select customerID 
    from samples.bakehouse.sales_transactions
)

-- COMMAND ----------

-- MAGIC %md
-- MAGIC #Tablo Oluşturma

-- COMMAND ----------

--create  schema deneme.veritabanlarim

create table islemlerim(
    musteriID string,
    zaman timestamp,
    fiyat decimal(10,2)
)

-- COMMAND ----------

insert into islemlerim values ('1','2023-01-01 00:00:00',100.00),
                              ('2','2023-01-02 00:00:00',200.00),
                              ('3','2023-01-03 00:00:00',300.00)


-- COMMAND ----------

select * 
from islemlerim

-- COMMAND ----------

update islemlerim
set fiyat = 700
where musteriID = '1'

-- COMMAND ----------

delete from islemlerim
where musteriID = '2'

-- COMMAND ----------

--drop table islemlerim

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## EK Çalışma Soruları
-- MAGIC
-- MAGIC - **Sorgu1:** Ülkelere göre müşteri sayısını ve satış tutarını hesapla
-- MAGIC - **Sorgu2:** Toplam satışı 1000’den fazla olan ülkeleri bul
-- MAGIC - **Sorgu3:** Her ülkedeki en düşük ve en yüksek işlem tutarını bul
-- MAGIC - **Sorgu4:** Belirli bir ayda (Mayıs 2024) işlem yapan müşterileri benzersiz olarak listele

-- COMMAND ----------

-- Sorgu1: Ülkelere göre müşteri sayısını ve satış tutarını hesapla
SELECT c.country, count(*) as total_customers , sum(t.totalPrice) as total_prices
FROM samples.bakehouse.sales_customers AS c
JOIN samples.bakehouse.sales_transactions AS t ON c.customerID = t.customerID
GROUP BY c.country



-- COMMAND ----------

--Sorgu2: Toplam satışı 1000’den fazla olan ülkeleri bul
SELECT c.country, sum(t.totalPrice) as total_prices
FROM samples.bakehouse.sales_customers AS c
JOIN samples.bakehouse.sales_transactions AS t ON c.customerID = t.customerID
GROUP BY c.country
HAVING total_prices > 1000



-- COMMAND ----------

--Sorgu3: Her ülkedeki en düşük ve en yüksek işlem tutarını bul
SELECT c.country, min(t.totalPrice), max(t.totalPrice)
FROM samples.bakehouse.sales_customers AS c
JOIN samples.bakehouse.sales_transactions AS t ON c.customerID = t.customerID
group by c.country

-- COMMAND ----------

--Sorgu4: Belirli bir ayda (Mayıs 2024) işlem yapan müşterileri benzersiz olarak listele
SELECT DISTINCT c.first_name
from samples.bakehouse.sales_transactions as t
Join samples.bakehouse.sales_customers as c on c.customerID = t.customerID
where dateTime  between '2024-05-01' and '2024-05-31'

-- COMMAND ----------

