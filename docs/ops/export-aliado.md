# Export aliado — CSV / GeoJSON

Endpoints públicos (sin auth), rate-limited vía throttle `openData`:

| Formato | Path | Uso |
|--------|------|-----|
| CSV | `GET /api/v1/open-data/export/points.csv` | Hojas de cálculo, import batch |
| GeoJSON | `GET /api/v1/open-data/export/points.geojson` | QGIS, uMap, Leaflet |
| JSON bundle | `GET /api/v1/open-data/export` | Snapshot unificado |

Coordenadas GeoJSON: `[longitude, latitude]` (RFC 7946).

Límite de filas: `OPEN_DATA_MAX_CSV_ROWS` (default 500).

UI: portal `/datos-abiertos`.
