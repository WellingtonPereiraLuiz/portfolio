# Wellington Luiz — Portfólio
te
Portfólio profissional de Wellington Luiz, desenvolvedor de software. Site estático em HTML/CSS/JS puro, com identidade visual inspirada em souls-like (Mortal Shell) tratada de forma limpa e profissional: fundo escuro, névoa e brasas sutis, tipografia serifada para títulos e monoespaçada para rótulos, tudo em tons de ciano.

🔗 **Site no ar:** https://wellingtonpereiraluiz.github.io/portfolio/

## Recursos

- **Navegação híbrida**: scroll contínuo com navbar fixa que acompanha a seção ativa (scrollspy)
- **PT / EN**: alternância de idioma no header, com preferência salva no navegador
- **Seções**: Sobre (bio, arsenal técnico, rota de ascensão), Carreira (linha do tempo), Projetos (grid com modal de detalhes) e Certificações (acordeão fluido)
- **Animações**: elementos revelam-se suavemente ao rolar a página, com névoa que "pulsa" a cada troca de seção
- **100% estático**: sem banco de dados nem servidor; todo o conteúdo fica em `js/app.js`

## Estrutura

```
index.html          o site
css/style.css       estilo
js/app.js           conteúdo (PORTFOLIO_DATA), renderização e interações
assets/             favicon, imagem de prévia para links (og-image.jpg) e certificados
```

Não há build step — é HTML/CSS/JS servido diretamente.

## Como editar o conteúdo

Todo o texto do site está no objeto `PORTFOLIO_DATA`, no topo de `js/app.js`: dados pessoais, arsenal técnico, rota de ascensão, projetos, certificações e carreira, cada texto com versão em português (`pt`) e inglês (`en`). Edite, faça commit e push na `main`: o GitHub Pages publica em cerca de um minuto.

- **Campos em inglês** são opcionais: se ficarem vazios, o site mostra o texto em português.
- **Idade automática**: na bio, `{idade}` é trocado pela idade calculada a partir de `BIRTH_DATE` (também no topo de `js/app.js`), e o número muda sozinho a cada aniversário.
- **Carga horária** das certificações (`hours`) é opcional: sem ela, o campo não aparece.

## Rodando localmente

Qualquer servidor estático funciona, por exemplo:

```bash
python3 -m http.server 8000
```

Depois acesse `http://localhost:8000`.

## Deploy

Publicado via GitHub Pages a partir da branch `main`.
