# Base técnica da atualização da política — 12/11/2026

Escopo: política pública da Wosch e instruções de exclusão. Não foram alterados o backend do UP, autorizações OAuth, tokens ou permissões de usuários. Não houve reenvio no Google Console nem resposta por e-mail.

## Verificado na produção do Dashboard UP

Aplicativo: https://app.upsevendigital.com.br/. Código em /opt/up-dashboard/current/backend, no servidor cadastrado do projeto. Arquivos locais e implantados coincidem por SHA-256:

- GoogleAdsConnectionService.php: 6485d404d233aa1ce8cc8df4555147c643bd640da5463b1692ad03facee8f3bc
- GoogleAdsService.php: 756ce080ae7792acf38a717bb647246fb589ed3764a68ddb33d0abf68c596c23
- GoogleAdsConnectionController.php: b4d2d66b52c18f1c37768cd1e1462af190f3ecc4baa0853d7983839f093725d1

Fluxo OAuth pede adwords, openid, email e profile. O fluxo de identificação utiliza id e e-mail. Dados Ads consultados incluem contas/administradores, campanhas, impressões, cliques, custo e conversões.

Refresh token persistido em system_settings.value_encrypted com Crypt::encryptString. Configuração efetiva: AES-256-CBC, chave presente, debug desativado, MySQL, cache file. Nenhuma chave ou valor de token foi exibido ou exportado.

Nginx usa TLS e redirecionamento HTTP→HTTPS. Raiz pública é frontend/build; backend e caches ficam fora dela. MySQL escuta em 127.0.0.1. Arquivo .env real: modo 600/root. Diretórios storage/cache: modo 775/www-data. Configuração Laravel compilada tem modo 644/www-data; isso não é um cofre de segredos e não comprova criptografia de disco.

Endpoints de conexão requerem auth:sanctum e o controlador verifica perfil administrador. OAuth state vinculado ao usuário, com expiração e consumo único. Status regular não retorna token; debug-report aceita include_secrets para administrador, portanto não se pode afirmar que nenhuma interface interna consegue mostrar credenciais.

## Limitações que NÃO foram ocultadas na política

1. Cache de credenciais descriptografadas de até 5 minutos; access token em cache até perto da expiração. Não há criptografia adicional nessas entradas de cache em arquivo. Criptografia do campo no banco não comprova proteção de todos os tokens em repouso.
2. disconnect remove value_encrypted/value_masked e metadados, e invalida o cache de credenciais da conexão. Não chama endpoint de revogação do Google e não apaga o cache de access token imediatamente nem histórico de métricas.
3. Não foi comprovada criptografia integral de disco, backup ou banco. A política não afirma isso.
4. Limitação de acesso à configuração por administrador não equivale a isolamento completo por cliente; há fluxo de resolução de conexões compartilhadas no serviço. A política não promete isolamento por tenant não demonstrado.

## Antes de declarar a pendência de segurança resolvida ao Google

Corrigir e validar a proteção de tokens nos caches, a revogação no Google e limpeza de credenciais/caches ao encerrar a conexão. Avaliar retirada de credenciais dos diagnósticos. Somente depois afirmar que todas as exigências foram atendidas. A atualização documental, sozinha, não corrige essas limitações.

Fontes oficiais consultadas:
- https://developers.google.com/terms/api-services-user-data-policy
- https://developers.google.com/identity/protocols/oauth2/policies

O Google exige transparência sobre acesso/uso/armazenamento/compartilhamento, proteção em trânsito e em repouso e tratamento seguro/revogação de tokens. Não foi realizada revisão jurídica integral nem há garantia de aprovação.
