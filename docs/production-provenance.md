# Proveniência do snapshot

Captura read-only dos recursos ativos da conta Cloudflare MK Smart.

- Pages: `mk-smart-saude`, deployment `dd9e11f3-54b3-4ccb-97f7-e1494b05c2b9`, estado `success`, publicado em 2026-12-07T23:00:04.62138Z; detalhes e hashes em `frontend/cloudflare-pages-manifest.json`.
- Worker: `mk-smart-api`; código atual em `backend/worker.js`.
- D1: `mk-smart-db`; estrutura em `database/schema.sql` (64 definições de tabelas, índices e gatilhos, sem registros clínicos).
- Segredos, chaves de criptografia, sessões e dados de pacientes foram excluídos.

A Pages foi enviada como implantação avulsa (`ad_hoc`) sem origem Git. A integração atual permite consultar o manifesto, mas não baixar os corpos dos assets do build. Portanto, a fonte estática do front-end continua pendente de recuperação do `dist` atual; o repositório ainda não representa todos os arquivos publicados.
