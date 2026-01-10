# final_sql_project
 PROJECT 2: INSURANCE PORTFOLIO ANALYSIS
 Layihənin məqsədi:
Tələbələr sığorta şirkətinin müştəri portfelini, ödənən zərərləri və agent performansını SQL vasitəsilə analiz etməli, nəticələri Excel-də vizuallaşdırmalı və PowerPoint-də təqdim etməlidirlər.
Məqsəd – sığorta gəlirliliyini, riskləri və satış performansını qiymətləndirməkdir.
________________________________________
Məlumat strukturu (Cədvəllər və sütunlar)
CUSTOMERS
Sütun adı	Məlumat tipi	İzah
customer_id	NUMBER	Müştərinin ID-si
full_name	VARCHAR2(100)	Müştərinin adı
gender	VARCHAR2(10)	Cins (Male/Female)
age	NUMBER	Müştərinin yaşı
city	VARCHAR2(50)	Müştərinin şəhəri
vehicle_type	VARCHAR2(30)	Maşın növü (Car, Truck, Motorcycle və s.)
________________________________________
AGENTS
Sütun adı	Məlumat tipi	İzah
agent_id	NUMBER	Agentin ID-si
agent_name	VARCHAR2(100)	Agentin adı
branch	VARCHAR2(50)	Filial adı
hire_date	DATE	İşə qəbul tarixi
region	VARCHAR2(50)	Region (Baku, Ganja və s.)
________________________________________
POLICIES
Sütun adı	Məlumat tipi	İzah
policy_id	NUMBER	Sığorta müqaviləsinin ID-si
customer_id	NUMBER	Müştəri ID-si
agent_id	NUMBER	Agent ID-si
policy_type	VARCHAR2(50)	Sığorta növü (Compulsory, Casco, Health və s.)
start_date	DATE	Başlama tarixi
end_date	DATE	Bitmə tarixi
premium_amount	NUMBER(10,2)	Sığorta haqqı (USD)
coverage_amount	NUMBER(10,2)	Əhatə məbləği (USD)
status	VARCHAR2(20)	Status (Active, Expired, Cancelled)
________________________________________
CLAIMS
Sütun adı	Məlumat tipi	İzah
claim_id	NUMBER	Zərər iddiası ID-si
policy_id	NUMBER	Hansı sığorta müqaviləsinə aiddir
claim_date	DATE	Zərərin baş verdiyi tarix
claim_amount	NUMBER(10,2)	Ödənilən zərər məbləği
claim_reason	VARCHAR2(100)	Zərərin səbəbi (Accident, Theft, Fire və s.)
status	VARCHAR2(20)	Status (Approved, Rejected, Pending)
________________________________________
PAYMENTS
Sütun adı	Məlumat tipi	İzah
payment_id	NUMBER	Ödəniş ID-si
policy_id	NUMBER	Sığorta müqaviləsinin ID-si
payment_date	DATE	Ödəniş tarixi
amount	NUMBER(10,2)	Ödənilən məbləğ
payment_method	VARCHAR2(20)	Ödəniş üsulu (Card, Cash, Online)
________________________________________
Tapşırıqlar və təlimatlar
I. SQL Analiz Tapşırıqları
Tələbələr aşağıdakı suallara cavab tapmaq üçün SQL sorğular yazmalıdırlar:
A. Ümumi göstəricilər
1.	Ümumi sığorta haqqı (premium) və ödənmiş zərər (claim) məbləğini hesabla.
2.	İl üzrə ümumi gəlir (premium – claims) trendini tap.
3.	Aktiv, başa çatmış və ləğv edilmiş müqavilələrin sayını çıxar.
4.	Ən çox sığorta müqaviləsi bağlayan 5 agenti tap.
5.	Ən çox gəlir gətirən 3 filial (branch) hansılardır?
________________________________________
B. Müştəri və risk analizi
6.	Şəhərlər üzrə müştəri sayı və orta sığorta haqqı.
7.	Müştəri yaş qruplarına görə ortalama zərər məbləği.
8.	Ən çox zərərə səbəb olan hadisə növləri (claim_reason).
9.	Ən riskli sığorta növü hansıdır (claim/policy nisbətinə görə)?
10.	Aktiv sığortaların orta əhatə məbləği (coverage_amount) nə qədərdir?
________________________________________
C. Agent performansı
11.	Hər agent üzrə ümumi satış (premium) və ödənmiş zərər (claim) məbləği.
12.	Agentin müştəri sayı və orta sığorta məbləği.
13.	Regionlar üzrə ümumi gəlirlilik faizi ( (premium - claims)/premium ).
________________________________________
D. Ödənişlər
14.	Ödəniş üsullarının (payment_method) payı və sayı.
15.	Gecikmiş ödənişlərin (start_date < payment_date) faizi.
16.	Müştəri başına orta ödəniş məbləğini tap.
________________________________________
II. Excel mərhələsi
SQL nəticələrini Excel-ə export edib:
•	Region və agentlər üzrə satış analiz cədvəli
•	İllik trend qrafiki (premium və claim)+
•	Ən riskli sığorta növlərinin pie chart-ı+
•	Top 5 agent və filial üzrə satış müqayisəsi
hazırlasınlar.+
________________________________________
III. PowerPoint mərhələsi
Təqdimatda tələbə aşağıdakıları göstərməlidir:
1.	Layihənin məqsədi və istifadə olunan cədvəllər
2.	Əsas tapıntılar (ən gəlirli agentlər, regionlar, sığorta növləri)
3.	Trend və nisbət qrafikləri
4.	Qısa nəticə və təkliflər (məsələn: “Casco sığortasında zərər nisbəti yüksəkdir, qiymət optimallaşdırılmalıdır”)
________________________________________
Bonus suallar (istəyə bağlı):
•	Hər agentin gəlirlilik faizi (profitability) nə qədərdir?
•	Müştəri səviyyəsində “claim ratio” (claims/premiums) hesabla.
•	2023 və 2024-cü illər arasında zərər məbləğinin artım faizi.

