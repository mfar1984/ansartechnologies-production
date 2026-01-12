-- ========================================
-- FIX PUBLIC HOLIDAYS DUPLICATE DATA
-- ========================================

-- Step 1: Delete ALL duplicates, keep only 1 per (date, name, type)
DELETE t1 FROM public_holidays t1
INNER JOIN public_holidays t2 
WHERE 
  t1.id > t2.id 
  AND t1.date = t2.date 
  AND t1.name = t2.name 
  AND t1.type = t2.type;

-- Step 2: Add UNIQUE constraint to prevent future duplicates
ALTER TABLE public_holidays
ADD UNIQUE KEY unique_holiday (date, name, type);

-- Step 3: Verify - should have NO duplicates now
SELECT 
  date, name, type, COUNT(*) as count
FROM public_holidays
GROUP BY date, name, type
HAVING COUNT(*) > 1;

-- Step 4: Show clean data
SELECT 
  type,
  COUNT(*) as total_holidays
FROM public_holidays
WHERE year = 2025
GROUP BY type;

