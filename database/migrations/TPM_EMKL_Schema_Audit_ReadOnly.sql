/* TPM / TFS - metadata-only audit, 2026-12-09.
   Belum dijalankan. Pilih database DEVELOPMENT/RESTORED di SSMS secara eksplisit.
   Tidak ada USE, DDL, DML, RESTORE, atau EXEC stored procedure bisnis.
   Jangan jalankan pada production untuk task ini.
   VIEW DEFINITION diperlukan untuk kelengkapan metadata; NULL bukan bukti tidak ada.
   Output definisi modul dapat mengandung informasi internal: review sebelum dibagikan.
*/
SELECT DB_NAME() AS SelectedDatabase,
       SERVERPROPERTY('ProductVersion') AS ProductVersion,
       HAS_PERMS_BY_NAME(DB_NAME(), 'DATABASE', 'VIEW DEFINITION') AS CanViewDefinition;

-- Seluruh nama objek: menghindari kesimpulan hanya berdasarkan nama EMKL.
SELECT s.name AS SchemaName, o.name AS ObjectName, o.type_desc, o.modify_date
FROM sys.objects o JOIN sys.schemas s ON s.schema_id=o.schema_id
WHERE o.is_ms_shipped=0 AND o.type IN ('U','V','P','FN','IF','TF','SN')
ORDER BY s.name,o.type_desc,o.name;

-- Kolom objek yang terkait; tidak mengasumsikan ejaan AdminEMKLFee/AdminEMKFee.
SELECT s.name AS SchemaName,o.name AS ObjectName,c.column_id,c.name AS ColumnName,
       TYPE_NAME(c.user_type_id) AS DataType,c.max_length,c.precision,c.scale,
       c.is_nullable,c.is_identity,c.is_computed,dc.definition AS DefaultDefinition
FROM sys.objects o
JOIN sys.schemas s ON s.schema_id=o.schema_id
JOIN sys.columns c ON c.object_id=o.object_id
LEFT JOIN sys.default_constraints dc ON dc.object_id=c.default_object_id
WHERE o.is_ms_shipped=0 AND o.type IN ('U','V') AND
 (o.name LIKE '%EMKL%' OR o.name LIKE '%EMKFee%' OR o.name LIKE '%Invoice%'
  OR o.name LIKE '%DebitNote%' OR o.name LIKE '%Counter%'
  OR o.name LIKE '%Document%' OR o.name LIKE '%GroupAccess%' OR o.name LIKE '%Menu%')
ORDER BY s.name,o.name,c.column_id;

SELECT SCHEMA_NAME(o.schema_id) AS SchemaName,o.name AS ObjectName,
       p.parameter_id,p.name AS ParameterName,TYPE_NAME(p.user_type_id) AS DataType,
       p.max_length,p.precision,p.scale,p.is_output
FROM sys.objects o JOIN sys.parameters p ON p.object_id=o.object_id
WHERE o.is_ms_shipped=0 AND
 (o.name LIKE '%EMKL%' OR o.name LIKE '%EMKFee%' OR o.name LIKE '%Invoice%'
  OR o.name LIKE '%DebitNote%' OR o.name LIKE '%Counter%' OR o.name LIKE '%RunningNumber%')
ORDER BY SchemaName,o.name,p.parameter_id;

-- Kandidat definisi SP/view/function: review numbering, identity, date filters,
-- currency, fee classification, status, locks, transaction, idempotency.
SELECT SCHEMA_NAME(o.schema_id) AS SchemaName,o.name AS ObjectName,
       o.type_desc,m.definition
FROM sys.objects o LEFT JOIN sys.sql_modules m ON m.object_id=o.object_id
WHERE o.is_ms_shipped=0 AND o.type IN ('P','V','FN','IF','TF') AND
 (o.name LIKE '%EMKL%' OR o.name LIKE '%EMKFee%' OR o.name LIKE '%Invoice%'
  OR o.name LIKE '%DebitNote%' OR o.name LIKE '%Counter%' OR o.name LIKE '%RunningNumber%')
ORDER BY SchemaName,o.name;

-- Semua PK/unique/index agar constraint penomoran dan fee dapat diperiksa.
SELECT SCHEMA_NAME(t.schema_id) AS SchemaName,t.name AS TableName,
       i.name AS IndexName,i.is_primary_key,i.is_unique,i.is_unique_constraint,
       i.has_filter,i.filter_definition,ic.key_ordinal,ic.is_included_column,
       c.name AS ColumnName
FROM sys.tables t JOIN sys.indexes i ON i.object_id=t.object_id
JOIN sys.index_columns ic ON ic.object_id=i.object_id AND ic.index_id=i.index_id
JOIN sys.columns c ON c.object_id=ic.object_id AND c.column_id=ic.column_id
WHERE t.is_ms_shipped=0 AND i.index_id>0
ORDER BY SchemaName,t.name,i.index_id,ic.index_column_id;

SELECT SCHEMA_NAME(pt.schema_id) AS ParentSchema,pt.name AS ParentTable,
       fk.name AS ForeignKeyName,pc.name AS ParentColumn,
       SCHEMA_NAME(rt.schema_id) AS ReferencedSchema,rt.name AS ReferencedTable,
       rc.name AS ReferencedColumn,fk.is_disabled,fk.is_not_trusted,
       fk.delete_referential_action_desc,fk.update_referential_action_desc
FROM sys.foreign_keys fk
JOIN sys.foreign_key_columns fc ON fc.constraint_object_id=fk.object_id
JOIN sys.tables pt ON pt.object_id=fc.parent_object_id
JOIN sys.columns pc ON pc.object_id=pt.object_id AND pc.column_id=fc.parent_column_id
JOIN sys.tables rt ON rt.object_id=fc.referenced_object_id
JOIN sys.columns rc ON rc.object_id=rt.object_id AND rc.column_id=fc.referenced_column_id
ORDER BY ParentSchema,ParentTable,ForeignKeyName,fc.constraint_column_id;

SELECT OBJECT_SCHEMA_NAME(parent_object_id) AS SchemaName,
       OBJECT_NAME(parent_object_id) AS TableName,name AS CheckConstraint,
       definition,is_disabled,is_not_trusted
FROM sys.check_constraints ORDER BY SchemaName,TableName,name;

SELECT SCHEMA_NAME(schema_id) AS SchemaName,name AS SynonymName,base_object_name
FROM sys.synonyms ORDER BY SchemaName,name;

SELECT OBJECT_SCHEMA_NAME(tr.parent_id) AS SchemaName,
       OBJECT_NAME(tr.parent_id) AS ParentObject,tr.name AS TriggerName,
       tr.is_disabled,sm.definition
FROM sys.triggers tr LEFT JOIN sys.sql_modules sm ON sm.object_id=tr.object_id
WHERE tr.is_ms_shipped=0 ORDER BY SchemaName,ParentObject,TriggerName;

SELECT OBJECT_SCHEMA_NAME(d.referencing_id) AS ReferencingSchema,
       OBJECT_NAME(d.referencing_id) AS ReferencingObject,
       d.referenced_server_name,d.referenced_database_name,
       d.referenced_schema_name,d.referenced_entity_name
FROM sys.sql_expression_dependencies d
ORDER BY ReferencingSchema,ReferencingObject,d.referenced_entity_name;

/* Tindak lanjut setelah metadata terkonfirmasi:
   - Ambil distribusi nilai Bill_Type pada tabel fee yang terbukti aktif.
   - Cocokkan price precision/scale, PK/FK, snapshot, nomor, print/paid status.
   - Cocokkan parameter dan result set SP dengan class VB.
   - Uji pada development terpisah; tidak ada uji mutasi dalam script audit ini.
   - Catalog dependency tidak mencakup seluruh dynamic SQL; review definisi manual.
*/
