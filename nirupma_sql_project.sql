create database hospital_management;
 use hospital_management;
 select * from appointments;
 select * from billing ;
 select * from patients ;
  select * from treatments ;
  select* from doctors;
  select count(*) as total_patients from patients;
  select * from patients limit 10;
  select count(*) as total_doctors from doctors;
    select* from doctors;
select distinct specialization from doctors;

select count(*) as total_appointment from appointments;
 select * from appointments;
select status, count(*) as total_appointment from appointments
group by status ;
select* from treatments;
select count(*) as total_treatment from treatments;



select*from billing;
select count(*)as total_billing from billing;
select max(amount) as max_amount,min(amount) as min_amount,avg(amount) as avg_amount from billing;

select payment_status , count(*) as bill_count from billing group by payment_status;

select max(amount) as max_amount,min(amount) as min_amount,avg(amount) as avg_amount from billing;
select count(*) as patient_without_appointments from patients p left join appointments a 
on p. patient_id= a.patient_id
where a .appointment_id is null;
select address,count(*) as patient_count 
from patients group by address 
order by patient_count desc;

select * from patients ;
select patient_Id ,gender,
concat( first_name,'  ',last_name) as patient_name,
Timestampdiff( year, date_of_birth,curdate()) as age from patients;


select 
case 
when timestampdiff( year,date_of_birth, curdate()) < 18 then 'under 18'
when timestampdiff( year,date_of_birth,curdate()) between 18 and 35 then '18-35'
when timestampdiff(year,date_of_birth,curdate()) between 36 and 55 then '36-55'
 else '56+'
 end as age_group,
 count(*) as patient_count
 from patients
 group by age_group
 order by patient_count desc;
 select
 year(registration_date) as year,
  month(registration_date) as month,
  count(*) as patient_count 
  from patients
  group by year,month
  order by month desc;
select d.specialization,
count(a.appointment_id) as total_appointments 
from appointments a join doctors d
on a.doctor_ID =d.doctor_id 
group by  d.specialization
order by total_appointments desc;
 
 select specialization ,count(*) as total_doctors
 from doctors
 group by specialization 
 order by  total_doctors desc;
 
 
 
 
 
 select specialization ,count(*) as total_doctors
 from doctors
 group by specialization 
 having count(*) <= 2;
 
 
 
 
 
 
select a.appointment_ID,
concat ( p.first_name,' ',p.last_name) as patient_name,
concat ( d.first_name,' ',d.last_name) as doctor_name,
d.specialization,
a. appointment_date,
a.appointment_time,
a.reason_for_visit,
a.status
from appointments a join patients p
on a.patient_id =p.patient_id
join doctors d
on  a.doctor_id=d.doctor_id 
order by a.appointment_date desc limit 5;


select 
concat ( d.first_name,' ',d.last_name) as doctor_name,
d.specialization,
 count(a.appointment_ID)as total_appointment
 from doctors d left join appointments a
 on a. doctor_ID =d.doctor_id
 group by doctor_name,d.specialization,d.doctor_ID
 order by total_appointment desc limit 5;
 
 
 select *from treatments;
 
 select 
  t.treatment_id,
t.appointment_id,
t.treatment_date,
t.treatment_type,
t.cost  from treatments t left join billing b
on t.treatment_ID =b.treatment_ID
where b.bill_ID is null;

select
p.patient_ID,
concat ( p.first_name,' ',p.last_name) as patient_name,
a.appointment_ID,
a.appointment_date,
a.status as appointment_status,
t.treatment_ID,
t.treatment_type,t.cost as treatment_cost,
b.bill_id,
b.amount as billing_amount,
b .payment_status from patients p join appointments a 
on p .patient_id=a.patient_id
left join treatments t
on a.appointment_ID =t.appointment_ID
left join billing b
on t.treatment_id =b.treatment_id
order by p.patient_ID, a.appointment_date;
select sum(amount) as total_revenue 
from billing 
where payment_status ="paid";
select payment_status,
count(*) bill_count,
sum(amount) as total_amount
from billing 
group by payment_status;






select *from appointments;
select *from doctors;
select *from billing;
 select count(*)as  failed_bill_count,
 sum(amount) as totak_faild_amount
 from billing
 where payment_status ="failed";
 select*from treatments;
 
 select treatment_ID,treatment_type,
 cost from treatments
 where cost >
 (
 select avg(cost) + 2  * stddev(cost)
           from treatments;
           
           
select *from patients  ;         
 select *from appointments  ;    
select p. patient_ID, 
 concat(p.first_name,' ',last_name) as patients_name,
 count(a.appointment_id) as appointment_count
 from patients p  left join appointments a
 on p. patient_id= a. patient_id
 group by p.patient_iD,patients_name
 having   appointment_count = 1;
select *from doctors  ;    
 select 
  concat(d.first_name,' ',last_name) as doctor_name,
d. specialization,
 count(a.appointment_id) as total_appointments
 
 from doctors d join appointments a 
 on d.doctor_ID = a.doctor_id
 group by doctor_name ,d.specialization, d.doctor_ID
 order by total_appointments desc limit 5;
          
           
 
 
 
 
 select *from treatments;
 
 
 
 select
 treatment_type,
 count(*) as treatment_count,
 rank() over(order by count(*) desc) as frequency_rank
 from treatments
 group by treatment_type;
 
 
 
 
 select *from appointments;
select 
year(appointment_date) as year, 
month(appointment_date) as month,
 count(*) as total_appointment 
 from appointments
 group by year, month 
 order by year,month;
 
  select *from billing;
select 
year (bill_date) as year ,
month(bill_date) as month ,
sum(amount) as total_revenue from billing 
where  payment_status ='paid '
group by year,month
order by year , month;
 
 
 select patient_id ,
 appointment_id , appointment_date,
 row_number() over (partition by
 patient_id order by  appointment_date) as visit_number from appointments;
 
 with patient_ltv as (
 select
 p.patient_id,
 concat(p.first_name,' ',p. last_name )as patient_name ,
 count(distinct a. appointment_id )as total_visits, 
 sum(b.amount)as total_spent, 
 avg (b.amount) as avg_spend
 from patients p left join appointments a 
 
 on p.patient_id = a.patient_id
 left join billing b on p .patient_id =b.patient_id
 and payment_status ='paid' group by p.patient_id ,patient_name 
 ) select *from patient_ltv;
 
 
 
 
 
 
 WITH patient_risk AS (
    SELECT
        p.patient_id,
        MAX(a.appointment_date) AS last_visit,
        SUM(CASE
            WHEN a.status IN ('Cancelled', 'No-show')
            THEN 1 ELSE 0
        END) AS dropoffs,
        SUM(CASE
            WHEN b.payment_status = 'Pending'
            THEN 1 ELSE 0
        END) AS pending_payments
    FROM patients p
    LEFT JOIN appointments a
        ON p.patient_id = a.patient_id
    LEFT JOIN billing b
        ON p.patient_id = b.patient_id
    GROUP BY p.patient_id
)
SELECT *
FROM patient_risk
WHERE
    DATEDIFF(CURDATE(), last_visit) > 180
    OR dropoffs >= 2
    OR pending_payments >= 1;
 
 
 
 CREATE VIEW patient_360 AS
SELECT
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    COUNT(DISTINCT a.appointment_id) AS total_appointments,
    SUM(b.amount) AS total_spent,
    MAX(a.appointment_date) AS last_visit
FROM patients p
LEFT JOIN appointments a
    ON p.patient_id = a.patient_id
LEFT JOIN billing b
    ON p.patient_id = b.patient_id
    AND b.payment_status = 'Paid'
GROUP BY p.patient_id, patient_name;

SELECT * FROM patient_360;