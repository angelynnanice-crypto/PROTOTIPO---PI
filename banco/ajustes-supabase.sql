-- PROPOSTA - NAO RODAR SEM REVISAR (o esquema real nao foi verificado)
-- 1) Padroniza os setores que ja existem nos registros
update registros set setor = 'Administrativo' where lower(setor) in ('administração','administracao');
update registros set setor = 'RH' where lower(setor) = 'rh';
-- 2) Usuario pode alterar so o proprio perfil (nome), sem mexer em papel/ativo
-- (ajuste os nomes das tabelas/colunas conforme o banco real)
-- create policy "perfil_editar_proprio" on perfis for update using (auth.uid() = id) with check (auth.uid() = id);
-- Trigger para impedir troca de papel/ativo por quem nao e gestor deve ser criado a parte.
