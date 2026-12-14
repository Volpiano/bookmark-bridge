# bookmark-bridge
Sincronismo de favoritos entre Chrome, Edge e Firefox.

# Política de privacidade — Bookmark Bridge

**O que a extensão lê:** os favoritos do navegador (títulos, endereços e pastas).

**Para onde os dados vão:** só para o projeto Supabase que **você** configura nas opções da extensão.
O desenvolvedor não opera servidor nenhum e não recebe cópia dos seus favoritos.

**O que é guardado no navegador:**
- a URL e a chave pública do seu projeto;
- o token de sessão;
- o estado da última sincronização.

A senha não é armazenada: ela só é enviada ao seu projeto Supabase no momento do login.

**O que é guardado no seu Supabase:**
- uma linha por favorito ou pasta, com título, endereço, pasta, posição e hora da alteração;
- o nome do navegador que fez a alteração.

As regras de acesso (Row Level Security) permitem que cada conta veja apenas as próprias linhas.

**Compartilhamento:** nenhum. Não há análise de uso, anúncios ou rastreamento.

**Como apagar tudo:** clique em *Sair* nas configurações e remova a extensão. No Supabase, apague as linhas da tabela `bookmark_nodes` ou o projeto inteiro.
