
-- CreateIndex
CREATE INDEX "boards_user_id_idx" ON "boards"("user_id");

-- CreateIndex
CREATE INDEX "agents_user_id_idx" ON "agents"("user_id");

-- CreateIndex
CREATE INDEX "agents_board_id_idx" ON "agents"("board_id");

-- CreateIndex
CREATE INDEX "teams_user_id_idx" ON "teams"("user_id");

-- CreateIndex
CREATE INDEX "teams_board_id_idx" ON "teams"("board_id");

-- CreateIndex
CREATE INDEX "generations_user_id_idx" ON "generations"("user_id");

-- CreateIndex
CREATE INDEX "generations_board_id_idx" ON "generations"("board_id");

-- CreateIndex
CREATE INDEX "generations_agent_id_idx" ON "generations"("agent_id");

-- CreateIndex
CREATE INDEX "generation_variants_generation_id_idx" ON "generation_variants"("generation_id");

-- CreateIndex
CREATE INDEX "api_keys_user_id_idx" ON "api_keys"("user_id");
