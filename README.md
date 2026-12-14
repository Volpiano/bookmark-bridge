<p align="center">
  <img src="img/logotipo.png" alt="Bookmark Bridge" width="480">
</p>

# Bookmark Bridge — manual de configuração

O **Bookmark Bridge** mantém os seus favoritos iguais no Google Chrome, no Microsoft Edge e no Mozilla Firefox.
Os favoritos ficam guardados num projeto [Supabase](https://supabase.com) **seu**: nenhum servidor de terceiros recebe os seus dados.

A configuração leva uns 15 minutos e só precisa ser feita uma vez.

**Sumário**

1. [Antes de começar](#1-antes-de-começar)
2. [Criar o projeto no Supabase](#2-criar-o-projeto-no-supabase)
3. [Criar a tabela de favoritos](#3-criar-a-tabela-de-favoritos)
4. [Criar a sua conta](#4-criar-a-sua-conta)
5. [Copiar a URL e a chave do projeto](#5-copiar-a-url-e-a-chave-do-projeto)
6. [Instalar a extensão](#6-instalar-a-extensão)
7. [Conectar cada navegador](#7-conectar-cada-navegador)
8. [Uso no dia a dia](#8-uso-no-dia-a-dia)
9. [Problemas comuns](#9-problemas-comuns)
10. [Perguntas frequentes](#10-perguntas-frequentes)
11. [Desinstalar e apagar os dados](#11-desinstalar-e-apagar-os-dados)

---

## 1. Antes de começar

**Faça uma cópia de segurança dos favoritos de cada navegador.** É o que garante a volta atrás se algo sair diferente do esperado.

| Navegador | Como exportar |
| --- | --- |
| Chrome | `Ctrl+Shift+O` → menu **⋮** → *Exportar favoritos* |
| Edge | `Ctrl+Shift+O` → menu **⋯** → *Exportar favoritos* |
| Firefox | `Ctrl+Shift+O` → *Importar e backup* → *Exportar favoritos para HTML…* |

No macOS, troque `Ctrl` por `Cmd`.

Você vai precisar de:

- uma conta gratuita no Supabase (dá para entrar com a conta do GitHub);
- um e-mail e uma senha para a conta da extensão (podem ser diferentes dos do Supabase).

## 2. Criar o projeto no Supabase

1. Acesse [supabase.com](https://supabase.com) e entre na sua conta.
2. Clique em **New project**.
3. Preencha:
   - **Name:** `bookmark-bridge` (ou o nome que preferir)
   - **Database Password:** gere uma senha e guarde num lugar seguro. A extensão não usa essa senha, mas você pode precisar dela no futuro.
   - **Region:** a mais próxima de você (no Brasil, *South America (São Paulo)*)
4. Clique em **Create new project** e espere a criação terminar (cerca de 2 minutos).

O plano gratuito do Supabase é mais do que suficiente: milhares de favoritos ocupam poucos megabytes.

## 3. Criar a tabela de favoritos

1. No menu lateral do projeto, abra **SQL Editor**.
2. Clique em **New query**.
3. Copie todo o conteúdo do arquivo [`supabase/schema.sql`](supabase/schema.sql) e cole no editor.
4. Clique em **Run**.

O resultado esperado é *Success. No rows returned*.

Para conferir, abra **Table Editor**: a tabela `bookmark_nodes` deve aparecer, marcada com **RLS enabled**.
O RLS (Row Level Security) é o que garante que cada conta só enxergue os próprios favoritos.

## 4. Criar a sua conta

A conta é o que liga os três navegadores: **use a mesma em todos**.

1. No menu lateral, abra **Authentication → Users**.
2. Clique em **Add user → Create new user**.
3. Informe o e-mail e a senha e marque **Auto Confirm User**.
4. Clique em **Create user**.

> **Alternativa:** criar a conta pelo botão **Criar conta** da própria extensão (passo 7).
> Nesse caso, o Supabase envia um e-mail de confirmação, e é preciso abrir o link antes do primeiro login.
> Para dispensar a confirmação, desligue **Confirm email** em *Authentication → Sign In / Providers → Email*.

## 5. Copiar a URL e a chave do projeto

1. Abra **Project Settings → API Keys** (em painéis mais antigos, *Project Settings → API*).
2. Copie e guarde:
   - a **Project URL**, no formato `https://xxxxxxxxxxxx.supabase.co`;
   - a chave **publishable** (começa com `sb_publishable_`) ou a chave **anon** (começa com `eyJ`).

> ⚠️ **Nunca use a chave `secret` ou `service_role` na extensão.** Ela ignora as regras de segurança e dá acesso total ao banco.
> A chave pública pode ficar na extensão sem risco: sem o login da sua conta, ela não lê nem grava nenhum favorito.

## 6. Instalar a extensão

Instale nos navegadores que você usa:

| Navegador | Loja |
| --- | --- |
| Google Chrome | Chrome Web Store: *link a publicar* |
| Microsoft Edge | Edge Add-ons: *link a publicar* |
| Mozilla Firefox (140 ou mais recente) | Firefox Add-ons: *link a publicar* |

Depois de instalar, fixe o ícone na barra de ferramentas:

- **Chrome:** ícone de quebra-cabeça → alfinete ao lado de *Bookmark Bridge*
- **Edge:** ícone *Extensões* → olho ao lado de *Bookmark Bridge*
- **Firefox:** ícone de quebra-cabeça → engrenagem → *Fixar na barra*

## 7. Conectar cada navegador

Conecte **um navegador de cada vez**, começando pelo que tem os favoritos mais organizados.
A estrutura dele vira a referência, e os outros só acrescentam o que for diferente.

1. Clique no ícone da extensão → **Configurações**.
2. Em **1. Projeto Supabase**, cole a URL e a chave do passo 5.
3. Em **2. Conta**, informe o e-mail e a senha do passo 4 e clique em **Entrar e sincronizar**.
4. Espere a mensagem *Pronto: N favoritos e N pastas sincronizados*.
5. Em **3. Este navegador**, dê um nome fácil de reconhecer (por exemplo, *Chrome do notebook*) e clique em **Salvar nome**.

<p align="center"><img src="img/configuracoes.png" alt="Página de configurações" width="560"></p>

Repita os passos 1 a 5 no segundo e no terceiro navegador, com a **mesma** URL, chave e conta.
Por fim, clique em **Sincronizar agora** no primeiro e no segundo navegador, para eles receberem o que veio dos outros.

**Como funciona a primeira sincronização de cada navegador:**

- pastas com o mesmo nome no mesmo lugar são unidas;
- favoritos com o mesmo endereço não são duplicados (`http`/`https` e a barra no final não contam como diferença);
- o que só existe naquele navegador é acrescentado aos demais.

## 8. Uso no dia a dia

Depois de configurado, não é preciso fazer mais nada.

- **Quando sincroniza:** alguns segundos depois de cada alteração, a cada 5 minutos e sempre que o navegador abre.
- **O que sincroniza:** a barra de favoritos e a pasta *Outros favoritos*. Criar, renomear, mover, reordenar e apagar, tudo é propagado.
- **Menu de favoritos do Firefox:** no Chrome e no Edge, aparece como a pasta *Menu de favoritos (Firefox)*, dentro de *Outros favoritos*.
- **Edições em dois navegadores ao mesmo tempo:** as alterações são combinadas campo a campo. Se você renomeia um favorito num navegador e o move em outro, as duas mudanças ficam. Se o mesmo campo mudou nos dois, vale a edição mais recente.
- **Editado num navegador e apagado em outro:** o favorito é mantido. Na dúvida, a extensão não apaga.

### O ícone da extensão

| Ícone | Significado |
| --- | --- |
| sem marca | Tudo sincronizado |
| **…** | Sincronizando |
| **!** | Erro: clique no ícone para ver a mensagem |
| **?** | Aguardando a sua confirmação (veja abaixo) |
| **off** | Não conectado: abra as configurações e entre |

<p align="center"><img src="img/popup.png" alt="Popup da extensão" width="300"></p>

### Proteção contra exclusões em massa

Se 15 itens ou mais (e pelo menos 20% do total) forem apagados de uma vez, a sincronização pausa e o ícone mostra **?**.
Isso evita que uma pasta apagada sem querer suma dos três navegadores.

Abra o popup e escolha:

- **Restaurar os itens:** recria o que sumiu, neste e nos outros navegadores;
- **Confirmar exclusões:** apaga em todos.

<p align="center"><img src="img/popup-confirmacao.png" alt="Pedido de confirmação de exclusões" width="300"></p>

Quando você confirma num navegador, cada um dos outros também pede a confirmação uma vez.

## 9. Problemas comuns

| Mensagem ou sintoma | Causa | Solução |
| --- | --- | --- |
| *E-mail ou senha incorretos* | A conta não existe nesse projeto, ou a senha está errada | Confira em *Authentication → Users* se o e-mail aparece. Se não aparecer, crie a conta (passo 4). Se aparecer, apague o usuário e crie de novo |
| *E-mail ainda não confirmado* | A confirmação de e-mail está ligada no Supabase | Abra o link que chegou no e-mail, ou crie o usuário com *Auto Confirm User* |
| *Tabela bookmark_nodes não encontrada* | O script SQL não foi rodado nesse projeto | Rode o `supabase/schema.sql` (passo 3) |
| *Informe a chave pública…* | O campo da chave ficou vazio | Cole a chave *publishable* ou *anon* (passo 5) |
| *Sessão expirada* | O acesso precisa ser renovado | Abra as configurações e entre de novo |
| Ícone **?** | Muitas exclusões de uma vez | Escolha *Restaurar* ou *Confirmar* no popup |
| Um navegador não recebe as mudanças | Ele está conectado a outro projeto ou a outra conta | Compare a URL e o e-mail nas configurações dos três navegadores |
| Pasta duplicada depois da primeira sincronização | A mesma pasta tinha nomes diferentes nos navegadores | Apague a cópia que sobrou; a exclusão vai para os outros |
| Projeto Supabase com domínio próprio não conecta | O endereço não termina em `supabase.co` | Ao clicar em *Entrar*, aceite a permissão de acesso que o navegador pede |

Se o problema continuar, [abra uma issue](../../issues) com o navegador, a versão da extensão e a mensagem que aparece no popup.
**Nunca publique a sua senha nem a chave `secret`.**

## 10. Perguntas frequentes

**Preciso pagar alguma coisa?**
Não. A extensão é gratuita, e o plano gratuito do Supabase atende com folga.

**Quem consegue ver os meus favoritos?**
Só quem tiver acesso ao seu projeto Supabase e à sua conta. O desenvolvedor da extensão não tem acesso.
Veja a [política de privacidade](PRIVACY.md).

**Posso usar em mais de um computador?**
Sim. Instale a extensão em cada navegador de cada computador e conecte todos ao mesmo projeto e à mesma conta.

**Posso continuar usando a sincronização da conta Google, Microsoft ou Mozilla?**
Pode. A sincronização própria de cada navegador e o Bookmark Bridge convivem. Só instale o Bookmark Bridge em todas as instalações desse navegador.

**Os separadores do Firefox são sincronizados?**
Não: o Chrome e o Edge não têm separadores. Eles continuam no Firefox, mas não aparecem nos outros.

**E favoritos especiais do Firefox, como "Mais visitados"?**
Ficam guardados no Firefox e no Supabase, mas não são criados no Chrome nem no Edge, que não aceitam esse tipo de endereço.

**Os favoritos de celular e os gerenciados pela empresa entram?**
Não. A extensão sincroniza só a barra de favoritos, *Outros favoritos* e o menu de favoritos do Firefox.

**Como troco de projeto ou de conta?**
Nas configurações, clique em **Sair**, ajuste a URL e a chave e entre de novo.
O navegador refaz a primeira sincronização, unindo os favoritos sem duplicar.

## 11. Desinstalar e apagar os dados

1. Em cada navegador, abra as configurações da extensão e clique em **Sair**.
2. Remova a extensão do navegador. Os seus favoritos **continuam** no navegador; só a sincronização para.
3. Para apagar a cópia guardada no Supabase, escolha uma opção:
   - rode no SQL Editor: `delete from public.bookmark_nodes;`
   - ou apague o projeto inteiro em *Project Settings → General → Delete project*.
