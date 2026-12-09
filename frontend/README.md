# WS Agenda Online — Front-end

SPA em Vue 3 + Vite que consome a API do backend e usa o Supabase Auth para o login.

## Configuração

```bash
npm install
cp .env.example .env
```

Preencha o `.env`:

| Variável                 | Descrição                                                   |
| ------------------------ | ----------------------------------------------------------- |
| `VITE_SUPABASE_URL`      | URL do projeto Supabase                                     |
| `VITE_SUPABASE_ANON_KEY` | Chave pública (anon) do Supabase                            |
| `VITE_API_URL`           | URL do backend. Opcional: o padrão é `http://localhost:3000` |

## Scripts

```bash
npm run dev      # servidor de desenvolvimento em http://localhost:5173
npm run build    # build de produção em dist/
npm run preview  # serve o build localmente
```

O backend precisa estar rodando (veja `../backend`) para as telas carregarem os dados.

## Organização

- `src/pages/`: uma página por rota (Login, Dashboard, Atendimentos, Formulário)
- `src/components/`: componentes reutilizáveis (cabeçalho, badge de status, cards e tabela)
- `src/router/`: rotas e guarda de autenticação
- `src/services/api.js`: cliente Axios da API
- `src/stores/authStore.js`: estado de autenticação (Pinia + Supabase)
