use financial;
select column;
select issue_date from financial_loan
limit 100;
ALTER TABLE financial.financial_loan
MODIFY emp_title VARCHAR(255);
UPDATE financial_loan
SET issue_date = STR_TO_DATE(issue_date, '%d-%m-%Y');

#change dtypes and date formats
update financial_loan 
set last_credit_pull_date= str_to_date(last_credit_pull_date, '%d-%m-%Y');

update financial_loan 
set next_payment_date = str_to_date(next_payment_date, '%d-%m-%Y');


update last_payment_date =str_to_date(last_payment_date,  '%d-%m-%Y');
#convery the date formats proper structureSELECT
   select  issue_date,
    CASE
        WHEN issue_date IS NOT NULL
        THEN STR_TO_DATE(issue_date, '%d/%m/%Y')
    END AS converted_date
FROM financial_loan;
SELECT 
    issue_date,
    STR_TO_DATE(issue_date, '%d-%m-%Y') AS converted_date
FROM financial_loan
LIMIT 10;
select * from financial_loan;


#shows blank values
select * from financial_loan 
where id = "" or address_state = ""
or application_type = "" or 
emp_length = "" or 
emp_title = "" or grade ="" or 
home_ownership = "" or issue_date ="" or 
last_credit_pull_date = "" or last_payment_date = "" or
member_id = "" or purpose = "" or sub_grade = "" or
term="" or verification_status ="" or annual_income="" or 
dti="" or installment ="" or int_rate="" or
loan_amount="" or total_acc="" or total_payment ="";


#Remove duplicates
select  id ,COUNT(*)
as total_count 
from financial_loan
group by id 
having count(*)>1;

#Remove null values

select 
sum(case when id is null then 1 else 0 end)as id_null,
sum(case when address_state is null then 1 else 0 end)as address_null,
sum(case when application_type is null then 1 else 0 end)as application_null,
sum(case when emp_length is null then 1 else 0 end)as emp_null,
sum(case when emp_title  is null then 1 else 0 end)as emp_title_null,
sum(case when home_ownership is null then 1 else 0 end)as home_ownership_null,
sum(case when last_credit_pull_date is null then 1 else 0 end)as last_credit_pull_date_null,
sum(case when issue_date is null then 1 else 0 end)as issue_date_null,
sum(case when grade is null then 1 else 0 end)as grade_null,
sum(case when last_credit_pull_date is null then 1 else 0 end)as last_credit_pull_date_null,
sum(case when  last_payment_date is null then 1 else 0 end)as  last_payment_date_null,
sum(case when member_id is null then 1 else 0 end)as member_id_null,
sum(case when purpose is null then 1 else 0 end)as ipurpose_null,
sum(case when sub_grade is null then 1 else 0 end)as sub_grade_null,
sum(case when term is null then 1 else 0 end)as term_null,
sum(case when verification_status is null then 1 else 0 end)as verification_status_null,
sum(case when annual_income is null then 1 else 0 end)as annual_income_null,
sum(case when dti is null then 1 else 0 end)as dti_null,
sum(case when  installment is null then 1 else 0 end)as installment_null,
sum(case when int_rate  is null then 1 else 0 end)as int_rate_null,
sum(case when loan_amount  is null then 1 else 0 end)as loan_amount_null,
sum(case when  total_acc is null then 1 else 0 end)as total_acc_null,
sum(case when total_payment  is null then 1 else 0 end)as total_payment_null
from financial_loan;

#REPLACE THE BLANK VALUES
update financial_loan set emp_title = "Unknown"
where emp_title = "";

select * from financial_loan;
#KPI INSIGHTS

#TOTAL LOAN
select count(*)as TOTAL_LOAN
from financial_loan;

#TOTAL LOAN AMOUNT FUNDED

select SUM(loan_amount)as Funded_Amount
from financial_loan;

#TOTAL LOAN AMOUNT FUNDED
select SUM(loan_amount)as Funded_amount
from financial_loan 
where MONTH(issue_date)= 12;

#TOTAL LOAN AMOUNT Received

select SUM(total_payment)as received_amount
from financial_loan fl;

#TOTAL LOAN AMOUNT Received MOM
select SUM(total_payment)as teceived_amt_mom
from financial_loan where MONTHNAME(issue_date) = 12;

#customers Highest Account
select  MAX(total_acc)as customer_high_acc
from financial_loan
;
#OBSERVATION
#THE CUSTOMERS MAX ACCOUNT IS 80 ACCOUNTS.
#AVG INTREST RATE
select 
AVG(int_rate) * 100 as intrest_rate
from financial_loan;
#OBSERVATION
#IN THE BANK MAXIMUM INTREST RATE PER BORROWER 0.107%
#High Installement
select MAX(installment)as High_insta
from financial_loan;

#OBSERVATION
#IN FINANCIAL BANK HIGH INSTALL EMI AMOUNT EACH HIGH BORROWER WILL PAY 1200.82

#High Grade of total Funded amount;

select sub_grade, sum(Loan_amount)as 
High_Funded_Amount
from financial_loan 
group by sub_grade
order by High_Funded_Amount desc 
limit 1;

#Observation 
#In High Total funded amount is funded for safe grade borrowers for maximum A5:11061800 OVERALL YEAR
select address_state, sum(Loan_amount)as 
High_Funded_Amount
from financial_loan 
group by address_state
order by High_Funded_Amount desc 
limit 1;

#Their High Lona amount Funded Max the state of CA TOTAL AMOUNT OF 22382800

select emp_length, sum(Loan_amount)as 
High_Funded_Amount
from financial_loan 
group by emp_length 
order by High_Funded_Amount desc 
limit 1;

#the total amount funded High Max 10+Years experience borrowers category only funded

select emp_title , sum(Loan_amount)as 
High_Funded_Amount
from financial_loan 
group by emp_title 
order by High_Funded_Amount desc 
limit 1;

#The max loan funded borrowers job title is unknown and total amount is 4499000


select month(issue_date)  , sum(Loan_amount)as 
High_Funded_Amount
from financial_loan 
group by month(issue_date)  
order by High_Funded_Amount desc 
limit 1;
#their funded amount of total amount in dec month funded max amount 23,367,900
select home_ownership, sum(issue_date)
as High_Funded_Amount
from financial_loan
group by home_ownership
order by High_Funded_Amount desc
limit 1;

#The loan provided max loan for house ownership Rental House more than 69816

#loan status high funded amt

select loan_status , sum(issue_date)
as High_Funded_Amount
from financial_loan
group by loan_status
order by High_Funded_Amount desc
limit 1;

#Good news of Loan status paid people High max borrowers funded amount fund to fully paid borrowers totally 127076
#purpose of loan
select purpose , sum(issue_date)
as High_Funded_Amount
from financial_loan
group by purpose 
order by High_Funded_Amount desc
limit 1;

#The loan amount provided max purpose of Credit card borrowers total amount 80520

#The terms of max funded amount
select term , sum(issue_date)
as High_Funded_Amount
from financial_loan
group by term
order by High_Funded_Amount desc
limit 1;

#their max borrowers give the loan High in the term 36 months for their 3 years

#verification status
select verification_status , sum(issue_date)
as High_Funded_Amount
from financial_loan
group by verification_status 
order by High_Funded_Amount desc
limit 1;

#In amount funded max borrowers identoy verification status not

#Find states with above-average total loan amount
with avgs as(
select address_state, sum(loan_amount)
as total_loan_amount
from financial_loan 
group by address_state 
)
select * from avgs  
where total_loan_amount >(
select  AVG(total_loan_amount ) 
 from avgs 
);
#OBSERVATION 
#FUNDED LOAN AMOUNT IN EACH STATE AVG HIGHEST TOTAL FUNDED AMOUNT IS IN GA AND CA 

#2. Find customers with above-average annual income
with avg_income as(
select member_id, sum(annual_income)as 
total_annual_income
from financial_loan 
group by member_id
)
select * from avg_income  
where total_annual_income>(
select avg(total_annual_income)
from avg_income 
);
#observation
#total member id avg high members income total amount 1302971, 1301833.

#The management wants to analyze monthly loan performance, including:
#Number of loans, Total loan amount, Total payment
select year(issue_date)as Yearly_perform ,
MONTH(issue_date)as monthly_perform,
SUM(total_payment )as loan_amt_received,
COUNT(id)as total_loans, 
SUM(loan_amount )as total_loan_amount
from financial_loan
group by MONTH(issue_date),
YEAR(issue_date )
order by yearly_perform  ,monthly_perform 

;

#Observation the management needs yearly and monthly performance of loan received and total loans every year and every month and total loan received
#yearly perform 2021
#monthly perform dec 2160 loans, #amount received dec 26220904, ttotal loan funded dec 23397900

#Management wants to identify grade and sub-grade combinations with a high number of unfavorable loan outcomes.
with identi as(
select grade , sub_grade ,loan_status ,
count(id)as loan_counts
from financial_loan fl 
group by 
grade , sub_grade ,loan_status
)
select * from identi 
order by loan_counts desc ;
#observation of total loans id's of unpaid borrowers using grade and sub-grade B5, B, A4, C2, A, C GRADE BORROWERS COUNTS OF BORROWER 68, 80, 100, 120

#The regional management team wants to identify the top 5 states with the highest total loan amount issued.
with total as(
select address_state, sum(loan_amount)as 
total_loan_amount from financial_loan 
group by address_state 
),
top as(
select address_state, total_loan_amount,
dense_rank() over (
order by total_loan_amount desc)
as five from total 
)
select * from top 
where five <= 5;
#observation
#top 5 region of loan amount funded highest state of CA, NY, TX, FL, NJ


#Management wants to analyze how the total loan amount changes month by month.

with loan as(
select MONTH(issue_date)as monthly_perf,
sum(loan_amount)as total_loan_amount
from 
financial_loan
group by month(issue_date )
)
select monthly_perf, 
total_loan_amount,
lag(total_loan_amount)
over (order by monthly_perf)as prev_month
from loan
;
#observation this is compares the month to month of each total loan amount improving compare each month Feb increase mar decr april is decrea and nov increa 1 lakhs and dec is increased highest amount

#The risk team wants to identify customers whose DTI is higher than the average DTI of customers within the same loan grade.

with loan_count as(
select grade, sum(dti)as total_dti,
count(id)as 
total_loan_counts from 
financial_loan 
group by grade 
),
loan_grad as(
select * from loan_count 
where total_dti >(
select avg(total_dti)as avg_dti
from loan_count 
))
select * from loan_grad;
)

#Observation analyze the management of total_dti avg in high avg and grade c, b, a, total dti is 641.7232, 572.224 and counts of 2756 and 4792 total count loans id's
select * from financial_loan;


