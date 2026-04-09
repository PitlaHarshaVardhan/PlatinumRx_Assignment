# Spreadsheet Analysis Instructions

This folder contains the instructions and formulas required to complete Phase 2 of the Data Analyst assignment. Since you are building an Excel or Google Sheets file named `Ticket_Analysis.xlsx`, follow these step-by-step instructions to satisfy the assignment requirements.

## Step 1: Data Preparation

1. Open a new Excel Workbook or Google Sheets document.
2. Save it as `Ticket_Analysis.xlsx`.
3. Create two sheets named `ticket` and `feedbacks`.
4. Copy the sample data provided from your assignment PDF into the appropriate sheets. Ensure both sheets have a column containing the `cms_id`.

---

## Step 2: Populating Data (Question 1)

**Goal:** Bring the `created_at` timestamp from the `ticket` sheet into the `feedbacks` sheet so that each feedback row knows when its ticket was created.

1. Go to the `feedbacks` sheet.
2. Create a new column header named `Ticket_Created_At`.
3. Assuming `cms_id` is in **Column A** of both sheets, and `created_at` is in **Column B** of the `ticket` sheet.
4. In the first data cell under `Ticket_Created_At` (e.g., C2), enter the following formula:

```excel
=VLOOKUP(A2, 'ticket'!A:B, 2, FALSE)
```

**Alternative (Using XLOOKUP - Modern Excel):**
```excel
=XLOOKUP(A2, 'ticket'!A:A, 'ticket'!B:B, "Not Found")
```
*Drag the formula down to apply it to all rows.*

---

## Step 3: Time Analysis (Question 2)

**Goal:** Count tickets created and closed on the **same day** and **same hour**, categorized by outlet.

Assuming you do this on the `ticket` sheet:
Let’s assume:
- **Column B:** `created_at` (Timestamp, e.g., "2023-11-01 14:30:00")
- **Column C:** `closed_at` (Timestamp, e.g., "2023-11-01 14:45:00")
- **Column D:** `outlet` (Name of the location, e.g., "Downtown")

### 1. Create Helper Columns
We need to extract the Date and the Hour from the timestamps to check if they match.

**Helper Column 1: "Same Day?"**
Create a new column and add this formula. It takes the integer portion of a Date/Time object which corresponds to just the date.
```excel
=IF(INT(B2) = INT(C2), TRUE, FALSE)
```

**Helper Column 2: "Same Hour?"**
Create another column to extract and compare the hour.
```excel
=IF(HOUR(B2) = HOUR(C2), TRUE, FALSE)
```

**Helper Column 3: "Same Day AND Same Hour?" (Optional for easing COUNTIFS)**
```excel
=AND(E2=TRUE, F2=TRUE)
``` *(Assuming E and F are your previous two helper columns)*

### 2. Count by Outlet
Now, create a summary table somewhere on the side or on a new sheet:

| Outlet | Same Day & Same Hour Count |
|--------|----------------------------|
| Downtown | ... |
| Suburb   | ... |

To get the count for "Downtown", assume the outlet names are in Column D, and Helper Column 3 (Same Day & Hour) is Column G.
Use the `COUNTIFS` formula:

```excel
=COUNTIFS(D:D, "Downtown", G:G, TRUE)
```

*(This counts rows where the outlet is "Downtown" and the combined Same Day & Hour condition is TRUE).*

### Alternative: Pivot Table Approach
1. Select your entire `ticket` data range (including helper columns).
2. Go to **Insert > PivotTable**.
3. Drag **Outlet** to the *Rows* area.
4. Drag your **"Same Day AND Same Hour?"** helper column to the *Filters* area and set the filter to **TRUE**.
5. Drag any unique ID (like `cms_id`) to the *Values* area and ensure it is set to **Count**.

This will automatically give you the requested summary for all outlets.
