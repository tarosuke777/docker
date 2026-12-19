env "hms" {
  src     = "file://schema.sql"
  url     = getenv("ATLAS_DB_URL")
  dev     = getenv("ATLAS_DEV_URL")
  exclude = ["flyway_schema_history", "vector_store"]

  diff {
    skip {
      drop_table  = true
      drop_column = true
    }
  }
}
