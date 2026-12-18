# Talenza HR Solutions
## Learning & Certification Reimbursement Management System

A Salesforce Lightning application for managing employee learning programs, certification enrolments, reimbursement requests, approval workflows, and payment tracking.

**Repository:** [Koushik-V26/Talenza-HR-Solutions](https://github.com/Koushik-V26/Talenza-HR-Solutions)  
**Platform:** Salesforce Developer Edition  
**Domain:** HR-Tech & Workforce Services

---

## 1. Project Overview

Talenza HR Solutions centralizes the process of managing employee training and certification reimbursements. It provides structured records for employees, training programs, enrolments, reimbursement requests, and payments.

The application supports HR review and approval activities, Finance payment processing, role-based access, automated task creation, and operational reporting through Salesforce Reports and Dashboards.

## 2. Objectives

- Maintain employee, training program, and learning enrolment information.
- Capture and track reimbursement requests.
- Validate requested and approved reimbursement amounts.
- Automate HR review tasks and reminder activities.
- Manage reimbursement approvals.
- Restrict access according to user responsibilities.
- Monitor reimbursement activity through reports and dashboards.

## 3. Key Features

- Five custom Salesforce objects with lookup and master-detail relationships.
- Formula fields and roll-up summary fields.
- Employee Reimbursement and Certification Reimbursement record types.
- Dynamic Forms, Lightning Record Pages, and approval Path configuration.
- Validation rules with a custom-permission bypass for administrators.
- Record-triggered, screen, and scheduled Flows.
- A multi-step Salesforce Approval Process.
- Apex service, trigger, handler, test data factory, and test classes.
- A Lightning Web Component (LWC) that displays reimbursement summary metrics.
- Role-based access for System Administrator, HR Manager, and Finance Officer.
- Summary, matrix, and joined reporting; bucket classification; summary formula; report subscription; and dashboard.

## 4. Technology Stack

| Area | Technology |
|---|---|
| CRM platform | Salesforce Developer Edition |
| User interface | Salesforce Lightning Experience |
| Component framework | Lightning Web Components (LWC) |
| Server-side logic | Apex |
| Data querying | SOQL |
| Declarative automation | Salesforce Flow and Approval Process |
| Security | Profiles, Permission Sets, Permission Set Groups, FLS, OWD, Role Hierarchy, Sharing Rules |
| Analytics | Salesforce Reports and Dashboards |
| Development environment | Lightning Studio / Salesforce development project |

## 5. Data Model

The solution uses the following custom objects:

| Custom Object | Purpose |
|---|---|
| `Employee__c` | Employee details, department, designation, employment status, and manager |
| `Training_Program__c` | Training provider, category, cost, duration, dates, and program status |
| `Reimbursement_Request__c` | Employee reimbursement claim, requested/approved amounts, status, and submission details |
| `Reimbursement_Payment__c` | Payment amount, date, status, method, and transaction reference |
| `Learning_Enrollment__c` | Employee enrolment, completion status, certificate details, and final score |

### Relationships

- Employee → Reimbursement Request: Master-Detail
- Employee → Learning Enrollment: Master-Detail
- Training Program → Learning Enrollment: Master-Detail
- Training Program → Reimbursement Request: Lookup
- Reimbursement Request → Reimbursement Payment: Master-Detail
- Employee → Employee: Self-Lookup for the manager relationship

### Formula and Roll-Up Summary Fields

**Formula fields**
- `Reimbursement Difference`: Requested Amount minus Approved Amount.
- `Completion Status`: Displays a completion label based on Enrollment Status.

**Roll-up summary fields**
- Employee: Total Requested Amount, Total Approved Amount, Total Reimbursement Requests.
- Training Program: Total Enrollments and Completed Enrollments.

## 6. Automation

| Automation | Type | Purpose |
|---|---|---|
| `Requested_Amount_Must_Be_Positive` | Validation Rule | Blocks zero or negative requested amounts unless the bypass permission applies |
| `Approved_Amount_Cannot_Exceed_Requested` | Validation Rule | Prevents approved amount from exceeding requested amount |
| `HR Reimbursement Task Assignment` | Record-Triggered Flow | Creates an HR review Task when a request reaches Submitted |
| Fault handling in HR task Flow | Flow Fault Path | Creates a high-priority error Task containing the Flow fault message |
| `Employee Reimbursement Submission` | Screen Flow | Collects employee and requested amount, then creates a Submitted request |
| `HR Pending Reimbursement Reminder` | Scheduled Flow | Creates a reminder Task for eligible requests that have not previously received one |
| `Talenza Reimbursement Approval` | Approval Process | Supports Manager Approval and HR Approval steps, with final approval/rejection status updates |

A queue named **HR Reimbursement Review** is used as the Task assignee for HR review and reminder activities.

## 7. Apex Implementation

The following Apex components were implemented:

| Component | Purpose |
|---|---|
| `ReimbursementService` | Calculates an approved amount from a requested amount and approval percentage; validates request values |
| `ReimbursementRequestTrigger` | Calls the trigger handler before insert and before update |
| `ReimbursementTriggerHandler` | Performs request amount validation and adds an error for invalid records |
| `ReimbursementTestDataFactory` | Creates test Employee and Reimbursement Request records |
| `ReimbursementServiceTest` | Tests service calculations and validation logic |
| `ReimbursementTriggerTest` | Tests positive and negative trigger scenarios and includes a `System.runAs` scenario |
| `ReimbursementBulkTest` | Inserts and verifies 200 reimbursement requests in a bulk test |

### Apex Test Results

The recorded test run showed:

| Test Class | Methods Passed |
|---|---:|
| `ReimbursementServiceTest` | 3 |
| `ReimbursementTriggerTest` | 3 |
| `ReimbursementBulkTest` | 1 |
| **Total** | **7 passed, 0 failures** |

Recorded code coverage at the time of testing:

| Apex Component | Coverage |
|---|---:|
| `ReimbursementRequestTrigger` | 100% |
| `ReimbursementService` | 85% |
| `ReimbursementTriggerHandler` | 100% |
| **Overall** | **90%** |

These figures reflect the captured test/coverage results and should be refreshed if the source code changes.

## 8. Lightning Web Component

### Reimbursement Summary

**Component:** `reimbursementSummary`  
**Apex controller:** `ReimbursementSummaryController`

The component displays:
- Total reimbursement requests.
- Total requested amount.
- Total approved amount.

The Apex controller uses an aggregate SOQL query with `COUNT()` and `SUM()` against `Reimbursement_Request__c`. The LWC calls the Apex method using `@wire`.

The component includes loading, empty, and error states. A **Refresh Summary** action uses `refreshApex` and displays a success or error toast.

### MVC Mapping

| Layer | Implementation |
|---|---|
| Model | Salesforce custom objects, particularly `Reimbursement_Request__c` |
| View | `reimbursementSummary.html` and `reimbursementSummary.css` |
| Client controller | `reimbursementSummary.js` |
| Server-side controller | `ReimbursementSummaryController.cls` |

## 9. Security Model

The application uses separate access configurations for System Administrator, HR Manager, and Finance Officer.

| Security Layer | Configuration |
|---|---|
| Profile | `Talenza Employee Profile`, cloned from Standard User |
| HR Permission Set | `Talenza HR Review Access` |
| HR Permission Set Group | `Talenza HR Access Group` |
| Finance Permission Set | `Talenza Finance Payment Access` |
| Finance Permission Set Group | `Talenza Finance Access Group` |
| Employee OWD | Private |
| Training Program OWD | Public Read Only |
| Reimbursement Request OWD | Controlled by Parent |
| Reimbursement Payment OWD | Controlled by Parent |
| Learning Enrollment OWD | Controlled by Parent |

Field-level security limits access to sensitive reimbursement information. HR has the required review and approval access. Finance can manage payment information while reimbursement approval fields remain read-only or restricted according to the configured permissions.

Sharing rules provide relevant Employee record access to HR Manager and Finance Officer. Both user personas were tested, including a negative test confirming that Finance Officer could not edit Approved Amount.

## 10. Reports and Dashboard

### Reports

The project includes the following reports:

1. **Employee Reimbursement Summary** — reviews employee and department reimbursement totals.
2. **Department-wise Reimbursement Status Matrix** — compares request statuses across departments.
3. **Employee Reimbursement and Payment Details** — presents employee, request, and payment information in a joined report layout.
4. **Reimbursement Requests by Status** — summarizes requests by status.

Additional reporting features include:
- `Reimbursement Amount Category` bucket field.
- `Approval Rate (%)` summary formula.
- Report subscription configured for HR review.

### Dashboard

**Dashboard:** Talenza HR Reimbursement Dashboard

Dashboard components:
- Department-wise requested amount chart.
- Reimbursement requests by status table.
- Requested versus approved amount chart.
- Department filter.

The dashboard was configured for viewer-based access and verified under both HR Manager and Finance Officer logins.

## 11. Data Loading

Sample Employee and Training Program data were imported. Employee upsert was demonstrated using the unique external ID field `Employee_ID__c`, and a second upsert run was used to check duplicate prevention.

A 200-record Reimbursement Request dataset was used for the bulk testing exercise. The captured storage snapshot showed 10 Employees, 5 Learning Enrollments, 3 Training Programs, 5 original Reimbursement Requests, and 2 Tasks before the 200-record bulk test records were added.

## 12. Testing and Validation

The implementation was checked through:
- Positive and negative validation-rule tests.
- Reimbursement trigger tests.
- `System.runAs` test scenario.
- 200-record bulk insertion test.
- 200-record update exercise.
- Approval-process testing through both approval steps.
- Actual HR task creation verification.
- Flow Debug and Apex debug log inspection.
- HR Manager and Finance Officer access tests.
- Dashboard and report visibility checks for both user personas.

## 13. Known Limitations and Further Work

The project was developed in Salesforce Developer Edition as an academic implementation. The following items should not be interpreted as implemented unless additional code or evidence is added:

- Advanced Apex patterns such as interfaces, abstract classes, custom metadata-driven behaviour, recursion guards, and trigger bypass frameworks were not part of the recorded Apex implementation.
- Batch, Queueable, Scheduled Apex, Platform Events, and external API integrations were not implemented.
- Manual sharing and team-based sharing were not separately demonstrated.
- Cross filters and custom dashboard colour-threshold configuration were not evidenced in the completed work.
- A second-org deployment/test run and a recorded project demonstration video remain separate submission activities.

Potential future enhancements include integration with payroll or banking systems, an employee self-service portal, notifications, and advanced reimbursement analytics.

## 14. Repository Structure

Recommended Salesforce source layout:

```text
Talenza-HR-Solutions/
├── README.md
└── force-app/
    └── main/
        └── default/
            ├── classes/
            ├── triggers/
            ├── flows/
            ├── objects/
            └── lwc/
                └── reimbursementSummary/
```

Include the Salesforce metadata and source files from the actual project. Do not upload passwords, access tokens, private keys, production data, or personal employee information.

## 15. Project Links

- **GitHub Repository:** https://github.com/Koushik-V26/Talenza-HR-Solutions
- **Salesforce Application:** Developed in Salesforce Developer Edition (org access is not public).
- **Project Demo Video:** Add the unlisted video URL after recording.
- **Final Implementation Report:** Add the submitted report location or link.

## 16. Acknowledgement

This project was developed as an academic Salesforce CRM implementation to demonstrate data modelling, declarative automation, Apex programming, Lightning Web Components, security configuration, testing, and reporting.

---

**Note for submission:** Update this README if source files, screenshots, test results, repository contents, or deployment details change. The project repository should contain the actual Salesforce source code, not only this documentation.
