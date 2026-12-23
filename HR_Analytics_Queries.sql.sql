CREATE DATABASE hr_analytics;
use hr_analytics;
Select database();
-- Total Employee
Select count(Employeeid)From hr_analytics;
-- Active employee
Select count(EmployeeId)  From hr_analytics where EmploymentStatus ="Active";
-- Average GrossSalary
Select avg(GrossSalary) From hr_analytics ;
-- Workforce Distribution By Department
Select Department,count(EmployeeId) From hr_analytics group by Department;
-- Year Wise Employee Cost Trend
Select EmployeeCostYear,sum(EmployeeCost) as TOtal_Cost From hr_analytics group by EmployeeCostYear having employeeCostyear >0;
-- Employee Attrition By Year
SELECT AttritionYear,COUNT(EmployeeId) AS Total_Exited FROM hr_analytics WHERE EmploymentStatus = 'Exited' GROUP BY AttritionYear;
-- Employee Attrition Reason
Select AttritionReason,count(EmployeeId) As Total_Exited From hr_analytics Where EmploymentStatus='Exited' Group by AttritionReason;
-- Employee JobLevel
Select Joblevel,count(EmployeeId) As Total_Employee From hr_analytics Group by Joblevel order by Joblevel;
-- Gender Diversity Analysis
Select Gender,count(EmployeeId) As Total_employee From hr_analytics group by gender;
-- Employee Distribution By WorkMode
Select WorkMode,count(EmployeeId) As Total_employee From hr_analytics group by WorkMode;
-- Employee Distribution By ShipMode
Select ShiftType,count(EmployeeId) As Total_employee From hr_analytics group by ShiftType;
 -- Employee Distribution By EmploymentStatus
Select EmploymentStatus,count(EmployeeId) As Total_employee From hr_analytics group by EmploymentStatus;

 
 