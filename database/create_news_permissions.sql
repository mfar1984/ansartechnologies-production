-- Insert News permissions
INSERT INTO `permissions` (`module`, `action`, `name`, `description`, `category`) VALUES
('news', 'view', 'View News', 'View news/blog listings', 'Content Management'),
('news', 'create', 'Create News', 'Create new news/blog article', 'Content Management'),
('news', 'edit', 'Edit News', 'Edit news/blog article', 'Content Management'),
('news', 'delete', 'Delete News', 'Delete news/blog article', 'Content Management'),
('news', 'publish', 'Publish News', 'Publish news/blog article', 'Content Management');

