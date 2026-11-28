# Neon Grid

Loja/catálogo gamer responsivo inspirado no visual de Neon Grid Studio, com vitrine pública e painel administrativo conectado ao Supabase.

## Requisitos
- Node.js 20+
- Conta gratuita no Supabase
- Conta na Vercel (para publicar)

## Rodar localmente
```bash
npm install
cp .env.example .env
npm run dev
```
No Windows PowerShell, copie `.env.example` para `.env` manualmente. Sem credenciais Supabase, o site abre em modo demonstração usando jogos fictícios de exemplo; o painel informa que precisa da configuração.

## Configurar o banco
1. Crie um projeto em https://supabase.com.
2. Abra SQL Editor e execute `supabase/schema.sql`.
3. Em Project Settings > API, copie Project URL e a chave `anon`/publishable.
4. Preencha `.env`:
```
VITE_SUPABASE_URL=https://SEU-PROJETO.supabase.co
VITE_SUPABASE_ANON_KEY=SUA_CHAVE_PUBLICA
```
5. Em Authentication > Users, crie o usuário administrador (e-mail e senha).
6. Reinicie `npm run dev`.

A política RLS permite leitura pública dos jogos e escrita somente para usuários autenticados. Não coloque `service_role` no frontend.

## Painel
Acesse `/admin`. Entre com o usuário criado no Supabase. É possível cadastrar, editar e excluir jogos, categorias, preços, imagens, avaliação, destaques e parceiros.

## Publicar na Vercel
1. Envie a pasta do projeto para um repositório GitHub.
2. Na Vercel, importe o repositório.
3. Framework: Vite; Build command `npm run build`; Output directory `dist`.
4. Em Settings > Environment Variables, cadastre `VITE_SUPABASE_URL` e `VITE_SUPABASE_ANON_KEY`.
5. Faça Deploy. O `vercel.json` já configura o fallback para as rotas do app.

## Personalização
- Identidade visual e responsividade: `src/styles.css`
- Textos, seções e componentes: `src/App.jsx`
- Jogos demonstrativos: `src/data.js`
- Estrutura do banco e permissões: `supabase/schema.sql`

## Importante antes de vender
Este projeto é uma base funcional de catálogo e gestão de produtos, não um checkout. O botão de disponibilidade ainda é demonstrativo. Para receber pagamentos e entregar chaves/licenças, integre um gateway (ex.: Mercado Pago/Stripe) usando funções server-side/Edge Functions, validação de pagamento por webhook e controle de estoque. Não exponha segredos de pagamento no navegador. Use imagens e marcas com autorização.
