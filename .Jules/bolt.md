## 2024-05-15 - Prisma/PostgreSQL Foreign Key Missing Indexes
**Learning:** In the backend Prisma schema with PostgreSQL, foreign keys do not automatically get indexes. Queries that frequently filter by these foreign keys (e.g., `userId` or `boardId`) will cause O(N) sequential scans, creating a major performance bottleneck as tables grow.
**Action:** Explicitly add `@@index([foreignKeyId])` to models if queries frequently filter by those foreign keys to prevent sequential scans.
