/*
                                 A. Ümumi göstəricilər

  1.	Ümumi sığorta haqqı (premium) və ödənmiş zərər (claim) məbləğini hesabla.*/
select
(select sum(premium_amount) from policies_insurance_large) as total_premiums,
(select sum(claim_amount) from claims_insurance_large) as total_claims
from dual;
/*2.	İl üzrə ümumi gəlir (premium – claims) trendini tap.*/
with premium as (select 20||substr(start_date,-2,2) as year, sum(premium_amount) as total_amount 
from policies_insurance_large
group by substr(start_date,-2,2)),
claims as(select 20||substr(claim_date,-2,2) as year,sum(claim_amount) as total_claims
from claims_insurance_large
group by 20||substr(claim_date,-2,2))
select p.year, p.total_amount,nvl(c.total_claims,0) as claim,
p.total_amount-nvl(c.total_claims,0) as trend
from premium p
left join claims c
on p.year=c.year;

/*3.	Aktiv, başa çatmış və ləğv edilmiş müqavilələrin sayını çıxar.*/
select status, count(*) as count_status from policies_insurance_large
group by status;
/*4.	Ən çox sığorta müqaviləsi bağlayan 5 agenti tap.*/
select p.agent_id,a.agent_name, count(p.policy_id) as count_policy 
from policies_insurance_large p
left join agents_insurance_large a
on p.agent_id=a.agent_id
group by p.agent_id,a.agent_name
order by count(p.policy_id) desc
fetch first 5 rows only; 
/*5.	Ən çox gəlir gətirən 3 filial (branch) hansılardır?*/
select a.branch,sum(pay.amount) 
from payments_insurance_large pay
left join policies_insurance_large pol
on pay.policy_id=pol.policy_id
left join agents_insurance_large a
on pol.agent_id=a.agent_id
group by a.branch
order by sum(pay.amount) desc
fetch first 3 rows only;

/*                              B. Müştəri və risk analizi

  6.	Şəhərlər üzrə müştəri sayı və orta sığorta haqqı.*/
select c.city,count(c.customer_id),round(avg(p.premium_amount),2) 
from customers_insurance_large c
left join policies_insurance_large p
on c.customer_id=p.customer_id
group by city;

/*7.	Müştəri yaş qruplarına görə ortalama zərər məbləği.*/
select 
case when c.age between 18 and 25 then '18-25'
    when c.age between 26 and 35 then '26-35'
    when c.age between 36 and 50 then '36-50'
    when c.age between 51 and 65 then '51-65'
    else '65+' end as age_category, 
round(avg(cl.claim_amount),2) as average_claim 
from customers_insurance_large c
left join policies_insurance_large p
on c.customer_id=p.customer_id
left join claims_insurance_large cl
on p.policy_id=cl.policy_id
group by case 
            when c.age between 18 and 25 then '18-25'
            when c.age between 26 and 35 then '26-35'
            when c.age between 36 and 50 then '36-50'
            when c.age between 51 and 65 then '51-65'
            else '65+' 
        end
order by case 
        when age_category = '18-25' then 1
        when age_category = '26-35' then 2
        when age_category = '36-50' then 3
        when age_category = '51-65' then 4
        else 5
        end;

/*8.	Ən çox zərərə səbəb olan hadisə növləri (claim_reason).*/
select c.claim_reason, sum(c.claim_amount) as sum_claim
from claims_insurance_large c
group by c.claim_reason
order by sum(c.claim_amount) desc;
/*9.	Ən riskli sığorta növü hansıdır (claim/policy nisbətinə görə)?*/
select p.policy_type, round(sum(c.claim_amount)/(select sum(claim_amount)from claims_insurance_large),2)*100||'%' as percent_of_claim
from claims_insurance_large c
left join policies_insurance_large p
on c.policy_id=p.policy_id
group by p.policy_type
order by percent_of_claim desc;
/*10.	Aktiv sığortaların orta əhatə məbləği (coverage_amount) nə qədərdir?*/
select status,round(avg(coverage_amount),2) from policies_insurance_large
where status='Active'
group by status;


/*                             C. Agent performansı

  11.	Hər agent üzrə ümumi satış (premium) və ödənmiş zərər (claim) məbləği.*/
select a.agent_id,a.agent_name,sum(p.premium_amount),nvl(sum(c.claim_amount),0) as sum_claim,
round(nvl(sum(c.claim_amount),0)/sum(p.premium_amount),2)*100 as percent_of_claim
from agents_insurance_large a
left join policies_insurance_large p
on a.agent_id=p.agent_id
left join claims_insurance_large c
on p.policy_id=c.policy_id
group by a.agent_id,a.agent_name
order by percent_of_claim desc;

/*12.	Agentin müştəri sayı və orta sığorta məbləği.*/
select a.agent_id, a.agent_name,count(p.customer_id)as count_customer,round(avg(p.premium_amount),2) as avg_prem_amount
from agents_insurance_large a
left join policies_insurance_large p
on a.agent_id=p.agent_id
group by a.agent_id,a.agent_name
order by avg_prem_amount desc, count_customer desc;
/*13.	Regionlar üzrə ümumi gəlirlilik faizi ( (premium - claims)/premium ).*/
select a.region,(sum(p.premium_amount)-sum(c.claim_amount))/sum(p.premium_amount)*100
from agents_insurance_large a
left join policies_insurance_large p
on a.agent_id=p.agent_id
left join claims_insurance_large c
on p.policy_id=c.policy_id
group by a.region;
/*                               D. Ödənişlər

  14.	Ödəniş üsullarının (payment_method) payı və sayı.*/
select payment_method,
round(
sum(amount)/
(select sum(amount) from payments_insurance_large),2)*100 as percent_payment_method,
count(payment_method) as count_payment_method
from payments_insurance_large
group by payment_method;
/*15.	Gecikmiş ödənişlərin (start_date < payment_date) faizi.*/
select 
(select count(*) 
from policies_insurance_large p
left join payments_insurance_large pa
on p.policy_id=pa.policy_id
where p.start_date<pa.payment_date)/(select count(*) from  payments_insurance_large)*100 as Interest_on_late_payments
from dual;


/*16.	Müştəri başına orta ödəniş məbləğini tap.*/
select pol.customer_id,round(avg(pay.amount),2) as aver_pay
from policies_insurance_large pol
left join  payments_insurance_large pay
on pol.policy_id=pay.policy_id
group by pol.customer_id
having round(avg(pay.amount),2)<>0
order by customer_id;

/*Bonus suallar (istəyə bağlı):
/*•	Hər agentin gəlirlilik faizi (profitability) nə qədərdir?*/
select a.agent_id,a.agent_name,(sum(p.premium_amount)-nvl(sum(c.claim_amount),0))/sum(p.premium_amount)*100 as profitability
from agents_insurance_large a
left join policies_insurance_large p
on a.agent_id=p.agent_id
left join claims_insurance_large c
on p.policy_id=c.policy_id
group by a.agent_id,a.agent_name
order by profitability desc,agent_id;
/*•	Müştəri səviyyəsində “claim ratio” (claims/premiums) hesabla.*/
select pol.customer_id, round(nvl(cl.claim_amount,0)/nvl(pol.premium_amount,0),2) as claim_ratio
from policies_insurance_large pol
left join claims_insurance_large cl
on pol.policy_id=cl.policy_id
order by claim_ratio desc;
/*•	2023 və 2024-cü illər arasında zərər məbləğinin artım faizi.*/
with premium as (select 20||substr(start_date,-2,2) as year, sum(premium_amount) as total_amount 
from policies_insurance_large
group by substr(start_date,-2,2)),
claims as(select 20||substr(claim_date,-2,2) as year,sum(claim_amount) as total_claims
from claims_insurance_large
group by 20||substr(claim_date,-2,2))
select p.year,nvl(c.total_claims,0)as claim,
round((nvl(c.total_claims,0)-lag(nvl(c.total_claims,0)) over(order by nvl(c.total_claims,0) desc))/lag(nvl(c.total_claims,0)) over(order by nvl(c.total_claims,0) desc)*100,2)
as percentage_increase_in_the_amount_of_loss
from premium p
left join claims c
on p.year=c.year
where p.year<>2022
;
