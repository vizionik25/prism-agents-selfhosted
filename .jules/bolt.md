## 2025-07-10 - Missing indexes on Foreign Keys in Prisma
**Learning:** The Prisma schema has several missing indexes on foreign keys which frequently appear in `find_many` queries. This is a significant bottleneck as it triggers sequential scans on tables.
**Action:** Always verify that frequently used foreign key fields are indexed, specifically when using them in `where` clauses with Prisma (e.g., `userId` on Board, Agent, Team, Generation, ApiKey; `boardId` on Agent, Team, Generation).
