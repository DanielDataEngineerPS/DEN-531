UPDATE DW.CALENDAR
SET
    -- 1. Federal Holiday Indicator (FED_HOL_IND)
    "FED_HOL_IND" = CASE
        -- New Year's Day (Jan 1) - Observed (Dec 31 / Jan 1 / Jan 2)
        WHEN ("MONTH" = 1 AND "DAY" = 1 AND "DAY_LONG" NOT IN ('Saturday', 'Sunday')) THEN 1  -- Jan 1 on a weekday
        WHEN ("MONTH" = 1 AND "DAY" = 2 AND "DAY_LONG" = 'Monday') THEN 1                    -- Jan 2 (if Jan 1 was Sunday)
        WHEN ("MONTH" = 12 AND "DAY" = 31 AND "DAY_LONG" = 'Friday') THEN 1                  -- Dec 31 (if Jan 1 of next year is Saturday)
        
        -- Memorial Day (Last Monday in May)
        WHEN ("MONTH" = 5 AND "DAY_LONG" = 'Monday' AND "DAY" >= 25) THEN 1
        
        -- Independence Day (July 4) - Observed (July 3 / July 4 / July 5)
        WHEN ("MONTH" = 7 AND "DAY" = 4 AND "DAY_LONG" NOT IN ('Saturday', 'Sunday')) THEN 1  -- July 4 on a weekday
        WHEN ("MONTH" = 7 AND "DAY" = 3 AND "DAY_LONG" = 'Friday') THEN 1                    -- July 3 (if July 4 was Saturday)
        WHEN ("MONTH" = 7 AND "DAY" = 5 AND "DAY_LONG" = 'Monday') THEN 1                    -- July 5 (if July 4 was Sunday)
        
        -- Labor Day (First Monday in September)
        WHEN ("MONTH" = 9 AND "DAY_LONG" = 'Monday' AND "DAY" <= 7) THEN 1
        
        -- Thanksgiving (Fourth Thursday in November)
        WHEN ("MONTH" = 11 AND "DAY_LONG" = 'Thursday' AND "DAY" BETWEEN 22 AND 28) THEN 1
        
        -- Day After Thanksgiving (Friday following Thanksgiving)
        WHEN ("MONTH" = 11 AND "DAY_LONG" = 'Friday' AND "DAY" BETWEEN 23 AND 29) THEN 1
        
        -- Christmas Day (Dec 25) - Observed (Dec 24 / Dec 25 / Dec 26)
        WHEN ("MONTH" = 12 AND "DAY" = 25 AND "DAY_LONG" NOT IN ('Saturday', 'Sunday')) THEN 1 -- Dec 25 on a weekday
        WHEN ("MONTH" = 12 AND "DAY" = 24 AND "DAY_LONG" = 'Friday') THEN 1                   -- Dec 24 (if Dec 25 was Saturday)
        WHEN ("MONTH" = 12 AND "DAY" = 26 AND "DAY_LONG" = 'Monday') THEN 1                   -- Dec 26 (if Dec 25 was Sunday)
        
        -- Default: Not a holiday
        ELSE 0
    END,

    -- 2. PS Holiday Indicator (PS_HOL_IND) - Using the same logic as the Federal holidays
    "PS_HOL_IND" = CASE
        -- New Year's Day Observed
        WHEN ("MONTH" = 1 AND "DAY" = 1 AND "DAY_LONG" NOT IN ('Saturday', 'Sunday')) THEN 1
        WHEN ("MONTH" = 1 AND "DAY" = 2 AND "DAY_LONG" = 'Monday') THEN 1
        WHEN ("MONTH" = 12 AND "DAY" = 31 AND "DAY_LONG" = 'Friday') THEN 1
        -- Memorial Day
        WHEN ("MONTH" = 5 AND "DAY_LONG" = 'Monday' AND "DAY" >= 25) THEN 1
        -- Independence Day Observed
        WHEN ("MONTH" = 7 AND "DAY" = 4 AND "DAY_LONG" NOT IN ('Saturday', 'Sunday')) THEN 1
        WHEN ("MONTH" = 7 AND "DAY" = 3 AND "DAY_LONG" = 'Friday') THEN 1
        WHEN ("MONTH" = 7 AND "DAY" = 5 AND "DAY_LONG" = 'Monday') THEN 1
        -- Labor Day
        WHEN ("MONTH" = 9 AND "DAY_LONG" = 'Monday' AND "DAY" <= 7) THEN 1
        -- Thanksgiving
        WHEN ("MONTH" = 11 AND "DAY_LONG" = 'Thursday' AND "DAY" BETWEEN 22 AND 28) THEN 1
        -- Day After Thanksgiving
        WHEN ("MONTH" = 11 AND "DAY_LONG" = 'Friday' AND "DAY" BETWEEN 23 AND 29) THEN 1
        -- Christmas Day Observed
        WHEN ("MONTH" = 12 AND "DAY" = 25 AND "DAY_LONG" NOT IN ('Saturday', 'Sunday')) THEN 1
        WHEN ("MONTH" = 12 AND "DAY" = 24 AND "DAY_LONG" = 'Friday') THEN 1
        WHEN ("MONTH" = 12 AND "DAY" = 26 AND "DAY_LONG" = 'Monday') THEN 1
        ELSE 0
    END,

    -- 3. Federal Holiday Description (FED_HOL_DESC)
    "FED_HOL_DESC" = CASE
        -- New Year's Day
        WHEN ("MONTH" = 1 AND "DAY" = 1 AND "DAY_LONG" NOT IN ('Saturday', 'Sunday')) THEN 'New Years Day'
        WHEN ("MONTH" = 1 AND "DAY" = 2 AND "DAY_LONG" = 'Monday') THEN 'New Years Day Observed'
        WHEN ("MONTH" = 12 AND "DAY" = 31 AND "DAY_LONG" = 'Friday') THEN 'New Years Day Observed'
        -- Memorial Day
        WHEN ("MONTH" = 5 AND "DAY_LONG" = 'Monday' AND "DAY" >= 25) THEN 'Memorial Day'
        -- Independence Day
        WHEN ("MONTH" = 7 AND "DAY" = 4 AND "DAY_LONG" NOT IN ('Saturday', 'Sunday')) THEN 'Independence Day'
        WHEN ("MONTH" = 7 AND "DAY" = 3 AND "DAY_LONG" = 'Friday') THEN 'Independence Day Observed'
        WHEN ("MONTH" = 7 AND "DAY" = 5 AND "DAY_LONG" = 'Monday') THEN 'Independence Day Observed'
        -- Labor Day
        WHEN ("MONTH" = 9 AND "DAY_LONG" = 'Monday' AND "DAY" <= 7) THEN 'Labor Day'
        -- Thanksgiving
        WHEN ("MONTH" = 11 AND "DAY_LONG" = 'Thursday' AND "DAY" BETWEEN 22 AND 28) THEN 'Thanksgiving Day'
        -- Day After Thanksgiving
        WHEN ("MONTH" = 11 AND "DAY_LONG" = 'Friday' AND "DAY" BETWEEN 23 AND 29) THEN 'Day After Thanksgiving'
        -- Christmas Day
        WHEN ("MONTH" = 12 AND "DAY" = 25 AND "DAY_LONG" NOT IN ('Saturday', 'Sunday')) THEN 'Christmas Day'
        WHEN ("MONTH" = 12 AND "DAY" = 24 AND "DAY_LONG" = 'Friday') THEN 'Christmas Day Observed'
        WHEN ("MONTH" = 12 AND "DAY" = 26 AND "DAY_LONG" = 'Monday') THEN 'Christmas Day Observed'
        -- Default: Empty string (or space/NULL depending on your schema rules)
        ELSE ''
    END,
    
    -- 4. PS Holiday Description (PS_HOL_DESC) - Set to match FED_HOL_DESC for consistency
    "PS_HOL_DESC" = CASE
        -- New Year's Day
        WHEN ("MONTH" = 1 AND "DAY" = 1 AND "DAY_LONG" NOT IN ('Saturday', 'Sunday')) THEN 'NEW YEARS DAY'
        WHEN ("MONTH" = 1 AND "DAY" = 2 AND "DAY_LONG" = 'Monday') THEN 'NEW YEARS DAY OBSERVED'
        WHEN ("MONTH" = 12 AND "DAY" = 31 AND "DAY_LONG" = 'Friday') THEN 'NEW YEARS DAY OBSERVED'
        -- Memorial Day
        WHEN ("MONTH" = 5 AND "DAY_LONG" = 'Monday' AND "DAY" >= 25) THEN 'MEMORIAL DAY'
        -- Independence Day
        WHEN ("MONTH" = 7 AND "DAY" = 4 AND "DAY_LONG" NOT IN ('Saturday', 'Sunday')) THEN 'INDEPENDENCE DAY'
        WHEN ("MONTH" = 7 AND "DAY" = 3 AND "DAY_LONG" = 'Friday') THEN 'INDEPENDENCE DAY OBSERVED'
        WHEN ("MONTH" = 7 AND "DAY" = 5 AND "DAY_LONG" = 'Monday') THEN 'INDEPENDENCE DAY OBSERVED'
        -- Labor Day
        WHEN ("MONTH" = 9 AND "DAY_LONG" = 'Monday' AND "DAY" <= 7) THEN 'LABOR DAY'
        -- Thanksgiving
        WHEN ("MONTH" = 11 AND "DAY_LONG" = 'Thursday' AND "DAY" BETWEEN 22 AND 28) THEN 'THANKSGIVING DAY'
        -- Day After Thanksgiving
        WHEN ("MONTH" = 11 AND "DAY_LONG" = 'Friday' AND "DAY" BETWEEN 23 AND 29) THEN 'DAY AFTER THANKSGIVING'
        -- Christmas Day
        WHEN ("MONTH" = 12 AND "DAY" = 25 AND "DAY_LONG" NOT IN ('Saturday', 'Sunday')) THEN 'CHRISTMAS DAY'
        WHEN ("MONTH" = 12 AND "DAY" = 24 AND "DAY_LONG" = 'Friday') THEN 'CHRISTMAS DAY OBSERVED'
        WHEN ("MONTH" = 12 AND "DAY" = 26 AND "DAY_LONG" = 'Monday') THEN 'CHRISTMAS DAY OBSERVED'
        -- Default: Empty string (or space/NULL depending on your schema rules)
        ELSE ''
    END

-- The WHERE clause ensures the update only applies to 2026 and subsequent years.
WHERE
    "YEAR" >= 2026;