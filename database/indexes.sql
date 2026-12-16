-- Supports filtering documents by category.
CREATE INDEX idx_documents_category_id ON documents (category_id);