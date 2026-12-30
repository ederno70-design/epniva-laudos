# EPNIVA — Perícia Veicular (IGP / 4ª CRP)

Pacote pronto para publicar **online e offline** no GitHub Pages (com suporte opcional ao Supabase) e salvar `.docx` direto na pasta sincronizada do OneDrive no PC.

## 1. Publicar no GitHub Pages (gratuito, HTTPS automático)
1. Crie um repositório **privado** (ou público, conforme sua preferência) no GitHub — ex.: `epniva-laudos`.
2. Suba **todos os arquivos desta pasta** (`index.html`, `manifest.json`, `sw.js`, `README_DEPLOY.md` e a pasta `supabase/`).
3. No repositório, vá em **Settings → Pages**.
4. Em **Source**, escolha **Deploy from a branch** → branch `main` → pasta `/ (root)` → **Save**.
5. Em cerca de 1 minuto o GitHub gera o link HTTPS do seu app (ex.: `https://SEU-USUARIO.github.io/epniva-laudos/`).

## 2. Instalar no celular (iPhone / Android)
- **iPhone (Safari):** abra o link HTTPS → botão **Compartilhar** → **Adicionar à Tela de Início**.
- **Android (Chrome):** abra o link HTTPS → menu `⋮` → **Instalar app** (ou **Adicionar à tela inicial**).
- A partir daí a **câmera contínua** e o uso **offline no depósito** (IndexedDB) funcionam normalmente.

## 3. Configurar leitura automática de PDFs (API Gemini)
1. Abra o app no navegador.
2. Clique no botão **`API Gemini`** (topo direito).
3. Cole sua chave do Google AI Studio e salve (ela fica guardada apenas no seu navegador).
4. Ao subir PDFs na aba **`Lote (PDFs)`**, o app extrai os dados automaticamente quando houver internet.

## 4. Salvar `.docx` direto no OneDrive (no PC)
1. Abra o mesmo link no **Chrome ou Edge** no computador.
2. Na aba **`Laudo & Exportar`**, clique em **`Pasta OneDrive`** e selecione a pasta já sincronizada do seu OneDrive do Estado.
3. Autorize a permissão de leitura/gravação quando o navegador pedir.
4. A partir daí, cada clique em **`Baixar Word (.docx)`** grava o arquivo direto nessa pasta e o OneDrive sobe para a nuvem sozinho.

## 5. Supabase (opcional — se quiser sincronizar banco entre celular e PC)
- O esquema de tabelas está em `supabase/schema.sql`.
- A Edge Function opcional para proxy seguro da chave Gemini está em `supabase/functions/gemini-laudo/index.ts`.
