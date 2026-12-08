# Worker de produção

`worker.js` é o bundle atual recuperado do Worker `mk-smart-api` na conta Cloudflare MK Smart. Ele é o artefato implantado; não é a estrutura modular original do código-fonte.

O arquivo não inclui os valores de secrets. A configuração de execução depende dos bindings existentes no Cloudflare (D1, R2, AI e variáveis de ambiente). Configure esses bindings e secrets fora do GitHub antes de implantar qualquer cópia.
