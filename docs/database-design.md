# Database design

The ERD source is [`erd.mmd`](erd.mmd). It describes five entities for the Knowledge Base: users, categories, documents, tags, and the document_tags junction table.

A user can create many documents. A category can contain many documents; `category_id` is optional so a document may be uncategorized. Documents and tags have a many-to-many relationship through `document_tags`, whose composite primary key prevents duplicate assignments.
