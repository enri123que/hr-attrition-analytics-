# hr-attrition-analytics-
End-to-end HR Attrition analytics project using SQL data cleaning &amp; segmentation, Power BI dashboards, and HTML report views.


# HR Attrition Analytics & Retention Dashboard

Welcome! This project is an end-to-end data analytics solution designed to understand employee turnover, spot high-risk attrition groups, and give actionable retention insights back to HR and leadership. 

Coming from a background of **6+ years in IT recruitment**, I've spent a lot of time seeing the real-world cost of employee turnover from lost productivity to long hiring cycles. Over the last 6 months, I've been leveling up my technical skills in **SQL** and **data analytics**. I built this project to bridge that gap: taking raw workforce data, cleaning and transforming it with SQL, and building a decision-ready dashboard in Power BI.

---

## Project Overview

When employees leave unexpected gaps, hiring managers feel the crunch immediately. The goal of this project is to answer key workforce questions:
* Which employee groups have the highest attrition rates?
* How heavily do overtime, pay bands, and tenure impact an employee's decision to leave?
* Where should HR focus retention efforts to make the biggest impact?

---

## Tech Stack & Tools Used

* **Database / Querying:** SQL (Data Cleaning, Standardizations, Window Functions, Categorical Bucketing, CTEs, Segment Analysis)
* **Visualization:** Power BI (`.pbix` multi-page dashboard)
* **Web / Documentation Support:** HTML views (`.html` reporting pages)
* **Domain:** HR Analytics & IT Talent Management

---

## Data Pipeline & SQL Workflow

Instead of importing raw data straight into Power BI, I processed and standardized everything in SQL first (`hr_analytics_cleaning_and_segmentation.sql`).

### Key SQL Steps:
1. **Data Cleaning & Standardization:** 
   * Normalized values in `BusinessTravel` (e.g., standardizing `Travel_Rarely` / `TravelRarely` to `Rare`).
   * Converted flags like `Attrition` into clear binary/status states (`LEFT` vs. `STAYED`).
2. **Feature Engineering (Grouping Data):**
   * Created clear demographic and work-profile buckets for easier analysis:
     * `AgeGroup`: Under 18, 18-25, 26-35, 36-45, 46-55, 55+
     * `ExperienceLevel`: Fresher, Beginner, Mid Level, Senior Level, Experienced
     * `TenureAtCompany`: New Hire, 1 to 5 years, 6 to 10, 11 to 20, 20+
     * `SalaryBand`: Below 3K, 3K-5K, 5K-8K, 8K-10K, Above 10K
3. **Deduplication:** 
   * Used a CTE with `ROW_NUMBER()` partitioned by `EmpID` to clean out duplicate records safely.
4. **Targeted Risk Segmentation:** 
   * Used `UNION ALL` queries to isolate and rank high-risk segments where the **Attrition Rate exceeds 25%** (filtered with a minimum sample size of 20 employees to keep findings statistically meaningful).

---

## Dashboard Structure (Power BI)

The dashboard (`.pbix`) is designed to walk an HR lead or Hiring Manager through the story from top-level metrics down to specific team behaviors:

* **Executive Summary:** High-level KPIs including Total Headcount, Total Attrition Count, Attrition Rate %, and overall workforce distribution.
* **Demographics & Tenure Breakdown:** Explores how age groups, tenure stages, and marital status correlate with exits.
* **Compensation & Workload Impact:** Analyzes how overtime pressure, monthly income bands, and travel frequency drive turnover.
* **Engagement & Action Table:** Focuses on job involvement, environment satisfaction, and work-life balance scores to pinpoint departments needing immediate attention.

*(Tip: Open `hr_attrition_dashboard.pbix` in Power BI Desktop to interact with slicers and visual filters.)*

---

## Key Insights & Recruiter's Perspective

Having managed IT recruiting pipelines, here are the core business takeaways from the analysis:

1. **Overtime is the Biggest Red Flag:** Employees working overtime consistently show significantly higher exit rates. In tech teams, unmanaged overtime leads straight to burnout and emergency backfill hiring.
2. **Early-Tenure Vulnerability:** A noticeable chunk of turnover occurs within the first 1-2 years (`New Hire` to early tenure). This points to an opportunity to improve onboarding and early career growth touchpoints.
3. **Compensation Band Bottlenecks:** Turnover spikes in lower-to-mid salary bands (under $5K/month). Regular market-rate benchmarking is often cheaper than paying agency recruitment fees to replace experienced talent.
4. **Data Thresholds Matter:** When filtering high-risk segments in SQL, setting headcount thresholds (e.g., `COUNT(EmpID) >= 20`) ensured we didn't panic over a small 3-person team having a 33% attrition rate just because 1 person left.

---

## Recommendations for HR Leadership

* **Targeted Overtime Audits:** Review sprint workloads and staffing levels in teams reporting heavy overtime.
* **Structured Onboarding Check-ins:** Implement 30-, 60-, and 90-day pulse checks for new hires to address expectations early.
* **Proactive Talent Pipelines:** Share segment risk data with Talent Acquisition teams so recruiters can build proactive candidate pipelines for high-churn designations before vacancies officially open.

---

### Connect with Me
I'm actively transitioning into **Data Analyst / HR Analytics** roles where I can combine my years of IT talent acquisition experience with strong SQL and visualization skills.

* **LinkedIn:** (https://www.linkedin.com/in/ritik-maheshwari-01a046159/)
* **Email:** ritikmaheshwari.900@gmail.com
