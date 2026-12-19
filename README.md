# BioTech Academia | Painel demonstrativo

Painel demonstrativo BioTech com dados simulados. A demonstração pública pode ser aberta sem cadastro em `https://walissonjc33-png.github.io/biotech-academia-demo/?demo=1`. A tela de acesso administrativo continua exigindo uma conta existente do Alpha Titan e verifica no Supabase o papel de proprietário, administrador global ou administrador ativo de academia. Não há cadastro público, dados reais de alunos nem conexão com a API da Pacto.

O diretório `builder/` contém o painel, a tela de autenticação Supabase e a logo BioTech. O painel continua usando dados fictícios; credenciais nunca são armazenadas no repositório. A chave `publishable` do Supabase é configuração pública de cliente, enquanto chaves `secret`/`service_role` nunca devem ser usadas no navegador.

## Publicação

O GitHub Actions compila o projeto Flutter Web mínimo e publica no Pages a cada push em `main` (ou manualmente pela aba Actions).

URL esperada: https://walissonjc33-png.github.io/biotech-academia-demo/
