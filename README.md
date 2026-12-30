# Wosch Software — novo site

Versão local em React + Vite. Publicado em https://woschsoftware.com/. Consulte DEPLOY.md para detalhes do backup e da publicação.

## Rodar

Requer Node.js 20.19+ ou 22.12+.

```sh
npm install
npm run dev
```

Abra o endereço exibido pelo Vite. `npm run build` gera a versão de produção em `dist`. `npm run preview` permite conferir essa versão.

No Mac, também é possível abrir `Iniciar.command`.

## Conteúdo e identidade

- W original preservado, fonte Manrope local e favicon 3D aprovado.
- Branco, preto e azul; interface responsiva com movimento reduzido.
- Demonstrações de operação, atendimento e automações, com dados ilustrativos identificados.
- Soluções com prévias, processo, cenas editoriais exclusivas sem texto, FAQ e contato.
- Contato usa o WhatsApp público do site atual: +55 41 99899-8431.
- O formulário prepara a mensagem; o visitante revisa e envia no WhatsApp. Não há envio automático, coleta em banco ou backend de formulário.
- Links legais apontam para as páginas já publicadas em woschsoftware.com.

## Editar

`src/main.jsx`: conteúdo e interações. `src/style.css`: layout e cores. `public/assets`: fonte, marca e posts aprovados. `public/favicon`: ícones da marca.

Não há credenciais, dados de monitoramento ou conversas do aplicativo neste projeto. Não foram adicionados analytics nem cookies de terceiros.

## Publicação futura

Hospedar `dist` em um serviço estático com HTTPS. Antes de substituir o site atual, revisar conteúdo, URLs, redirects das páginas de serviço e metadados de compartilhamento. A versão atual foi publicada; futuras alterações precisam de novo build e publicação.

## Padrão de imagens

Não reutilizar posts do Instagram no site. Cenas próprias por seção, sem texto embutido quando já existe texto ao redor. Logo principal com transparência real e sem placa de fundo; favicon 3D aprovado, com cantos transparentes. Prompts e origem em `ASSETS.md`.

Atualização: todas as fotografias e ilustrações editoriais foram retiradas da página. Somente a logo permanece como imagem; as demonstrações são componentes React.

## Páginas legais preservadas

As pastas public/politica-de-privacidade, public/termos-de-servico e public/exclusao-de-dados contêm as páginas legais no novo layout, com texto original integralmente preservado. Mantê-las em todo build e publicação, nos mesmos endereços: são usadas por Meta e Google Ads. Não remover ou redirecionar sem revisar as integrações. Os hashes constam em legal-pages.sha256.json. Esta preservação não representa revisão jurídica nem garantia de aprovação das plataformas.

Layout legal atualizado: CSS próprio legal-wosch.css, Manrope local, sumário navegável, header/footer e favicon aprovados. Verificação de texto em legal-content-verification.json; hashes de arquivos publicados em legal-pages.sha256.json.

## Atualização Google Ads — 12/11/2026

Política e exclusão atualizadas e publicadas nos endereços permanentes. Consultar VERIFICACAO-GOOGLE-ADS.md: a redação descreve controles reais e limitações do cache/revogação. A alteração documental não significa correção do backend, aprovação Google ou reenvio da verificação OAuth.
