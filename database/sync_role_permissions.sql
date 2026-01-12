-- ========================================
-- SYNC ROLE PERMISSIONS SAFEGUARD
-- ========================================
-- Run this script whenever:
-- 1. New permissions added
-- 2. New role created
-- 3. Suspicious "403 Forbidden" errors
-- ========================================

-- 1. Fix any broken permissions (NULL module/action)
UPDATE permissions 
SET module = COALESCE(module, 'unknown'),
    action = COALESCE(action, 'unknown')
WHERE module IS NULL OR action IS NULL;

-- 2. Ensure Super Admin (Role 1) has ALL permissions
INSERT INTO role_permissions (role_id, permission_id)
SELECT 1 as role_id, p.id as permission_id
FROM permissions p
WHERE p.id NOT IN (
  SELECT permission_id FROM role_permissions WHERE role_id = 1
);

-- 3. Sync Administrator (Role 2) with Super Admin
INSERT INTO role_permissions (role_id, permission_id)
SELECT 2 as role_id, p.id as permission_id
FROM permissions p
WHERE p.id IN (
  SELECT permission_id FROM role_permissions WHERE role_id = 1
)
AND p.id NOT IN (
  SELECT permission_id FROM role_permissions WHERE role_id = 2
);

-- 4. Report: Show permission counts per role
SELECT 
  r.id as role_id,
  r.name as role_name,
  COUNT(DISTINCT rp.permission_id) as total_permissions,
  (SELECT COUNT(*) FROM permissions) as total_available
FROM roles r
LEFT JOIN role_permissions rp ON r.id = rp.role_id
GROUP BY r.id, r.name
ORDER BY r.id;

-- 5. Report: Show missing modules per role (if any)
SELECT 
  r.id as role_id,
  r.name as role_name,
  p.module,
  COUNT(*) as missing_count
FROM roles r
CROSS JOIN (SELECT DISTINCT module FROM permissions WHERE module IS NOT NULL) p
WHERE r.id > 2 -- Skip Super Admin & Administrator
  AND NOT EXISTS (
    SELECT 1 
    FROM role_permissions rp2
    JOIN permissions p2 ON rp2.permission_id = p2.id
    WHERE rp2.role_id = r.id AND p2.module = p.module
  )
GROUP BY r.id, r.name, p.module
ORDER BY r.id, p.module;

-- ========================================
-- VALIDATION QUERIES
-- ========================================

-- Check if any permission has duplicate entries
SELECT permission_id, role_id, COUNT(*) as duplicate_count
FROM role_permissions
GROUP BY permission_id, role_id
HAVING COUNT(*) > 1;

-- Check if any permission names don't follow convention (module_action)
SELECT id, module, action, name
FROM permissions
WHERE name != CONCAT(module, '_', action)
  AND module IS NOT NULL 
  AND action IS NOT NULL
ORDER BY module, action;

