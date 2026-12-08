# MK Smart Saúde

Repositório público para versionar a versão atual do sistema SaaS para clínicas, obtida dos recursos ativos da Cloudflare MK Smart. Não utiliza como fonte o repositório antigo da conta Salmeida.

## Conteúdo disponível

- `backend/worker.js`: bundle atual do Worker `mk-smart-api`.
- `database/schema.sql`: estrutura atual do D1, sem registros de pacientes.
- `frontend/cloudflare-pages-manifest.json`: inventário do deploy Pages de produção com nomes e hashes dos arquivos.
- `docs/production-provenance.md`: origem e estado dos artefatos recuperados.

## Estado do versionamento

O Worker e o esquema do D1 foram recuperados diretamente da Cloudflare. O front-end publicado continua pendente: o deploy Pages foi enviado como `ad_hoc`, sem vínculo Git, e a API disponível informa os hashes dos arquivos, mas não permite baixar seus conteúdos. Consulte `frontend/README.md` para a lacuna e o caminho de recuperação. O repositório ainda não contém todos os arquivos do build atual.

Segredos e dados clínicos não são versionados. A integração oficial da Meta também permanece fora do escopo deste snapshot.
