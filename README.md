# focus-skill

Skill do Claude Code para estudar com TDAH. Quando ligada, o Claude:

- responde em formato que dá para agir: próxima ação primeiro, passos numerados, até 5 itens por lista
- ensina qualquer assunto: revisa exercícios, dá dicas em níveis, nunca entrega a resposta antes de você tentar
- fecha cada sessão de exercícios mostrando o objetivo de longo prazo, o que você já percorreu, um parabéns pela conquista e uma frase motivacional ligada a uma personalidade da área (ex.: Física, Albert Einstein)
- salva o objetivo e as conquistas em `progresso.md`, na sua pasta de estudo, e retoma de onde você parou na próxima sessão
- oferece páginas HTML para visualizar conteúdo quando ajuda
- avisa quando há versão nova da skill e pergunta se você quer atualizar

Ela só liga quando você digita `/focus-skill`. Nunca liga sozinha.

## Estrutura

| Arquivo | Para quê |
|---|---|
| `SKILL.md` | Instruções da skill (o Claude lê este arquivo) |
| `assets/page-template.html` | Modelo das páginas HTML de visualização |
| `scripts/update.sh` | Verifica e aplica atualizações da skill |
| `references/` | Material extra, carregado só quando necessário |

---

## Instalação para usuários

Tempo: cerca de 2 minutos. Precisa do [Claude Code](https://claude.com/claude-code) e do git instalados.

### Opção A: prompt de instalação (mais fácil)

Abra o Claude Code, copie o texto abaixo e cole:

```text
Instale a skill focus-skill do Claude Code para mim.

Repositório: https://github.com/thonycsdev/focus-skill
Destino: ~/.claude/skills/focus-skill (vale para todos os meus projetos)

1. Confira se o git está instalado e se o destino está livre. Se já existir algo no destino, pare e me pergunte. Não apague nem sobrescreva nada.
2. Rode: git clone https://github.com/thonycsdev/focus-skill.git ~/.claude/skills/focus-skill
3. Confira se ~/.claude/skills/focus-skill/SKILL.md existe e contém a linha "name: focus-skill".
4. Me mostre um resumo curto do que o SKILL.md faz.
5. Se algo falhar, me diga a causa e como resolver. Se deu certo, me diga para abrir uma sessão nova e digitar /focus-skill.

Não edite os arquivos da skill e não mude outras configurações.
```

Para instalar em um projeto só, abra o Claude Code na pasta do projeto e troque `~/.claude/skills/focus-skill` por `.claude/skills/focus-skill` no prompt.

### Opção B: um comando no terminal

Para todos os projetos:

```bash
git clone https://github.com/thonycsdev/focus-skill.git ~/.claude/skills/focus-skill
```

Para um projeto só, rode dentro da pasta do projeto:

```bash
git clone https://github.com/thonycsdev/focus-skill.git .claude/skills/focus-skill
```

### Opção C: link simbólico (para quem vai editar a skill)

Se você já baixou o repositório em outra pasta, rode dentro dela:

```bash
mkdir -p ~/.claude/skills && ln -s "$PWD" ~/.claude/skills/focus-skill
```

As mudanças que você fizer na pasta valem para a skill instalada, sem reinstalar.

### Testar

1. Abra uma sessão nova.
2. Digite `/focus-skill`.
3. O Claude responde `Focus mode on.`

Se o comando não aparecer: confira que existe `~/.claude/skills/focus-skill/SKILL.md` e abra uma sessão nova.

### Usar

| Comando | O que faz |
|---|---|
| `/focus-skill` ou `/focus-skill on` | Liga o modo focus |
| `/focus-skill on <pedido>` | Liga e já responde ao pedido |
| `/focus-skill off` | Desliga e volta ao estilo normal |

Com o modo ligado, skills de ensino como `learn` não são acionadas sozinhas. Comandos que você mesmo digitar continuam funcionando.

### Seu progresso

O arquivo `progresso.md` é criado no fim da primeira sessão de exercícios, na pasta em que você abriu o Claude Code. Para retomar, abra o Claude Code na mesma pasta e digite `/focus-skill`.

Você pode editar ou apagar o arquivo. Se não quiser salvar, peça: "não salve meu progresso". Se a pasta for um repositório git e você não quiser publicar o arquivo, adicione `progresso.md` ao `.gitignore`.

### Atualizar

Ao ligar, a skill verifica se há novidades na branch `main` do repositório oficial. Se houver, ela pergunta se você quer atualizar. Nada muda sem o seu "sim". Sem internet, ela liga normalmente.

O Claude Code pode pedir permissão para rodar `scripts/update.sh`.

Se a sua versão ainda não tem essa verificação, ou se preferir atualizar na mão:

```bash
git -C ~/.claude/skills/focus-skill pull
```

### Desinstalar

Se instalou com `git clone` (opções A e B), apague a pasta:

```bash
rm -rf ~/.claude/skills/focus-skill
```

Se instalou com link simbólico (opção C), apague só o link. Seus arquivos continuam onde estão:

```bash
rm ~/.claude/skills/focus-skill
```

---

## Instalação para agentes

Instruções para um agente de IA (Claude Code ou outro) instalar esta skill a pedido do usuário.

### Regras

- Instale só se o usuário pediu.
- Não sobrescreva nada. Se o destino já existe, pare e pergunte ao usuário.
- Use `git clone` direto no destino. Use link simbólico só se o usuário já tem o repositório em outra pasta e quer editar a skill.
- Não edite `SKILL.md` durante a instalação.

### Passos

Rode os passos 2 a 4 na mesma sessão de shell, ou defina `DEST` de novo em cada comando.

1. Escolha o destino. Se o usuário não disse, use todos os projetos:
   - todos os projetos: `DEST="$HOME/.claude/skills/focus-skill"`
   - um projeto só: `DEST="<raiz do projeto>/.claude/skills/focus-skill"`
2. Confira que o destino está livre. Se o comando falhar, pare e pergunte ao usuário:

   ```bash
   test ! -e "$DEST" && test ! -L "$DEST"
   ```

3. Instale:

   ```bash
   git clone https://github.com/thonycsdev/focus-skill.git "$DEST"
   ```

   Se o usuário já tem o repositório e quer editar a skill, use o caminho absoluto dele em `SRC`:

   ```bash
   mkdir -p "$(dirname "$DEST")" && ln -s "$SRC" "$DEST"
   ```

4. Verifique:

   ```bash
   grep -q '^name: focus-skill$' "$DEST/SKILL.md" && echo "focus-skill instalada em $DEST"
   ```

5. Diga ao usuário: "Instalada. Abra uma sessão nova e digite `/focus-skill`."

### Como a skill se comporta (para agentes)

- `disable-model-invocation: true`: o agente nunca deve ligar a skill sozinho. Só o usuário liga, com `/focus-skill`.
- O argumento (`on`, `off` ou vazio) chega como `$ARGUMENTS`. `off` desliga; qualquer outro valor liga.
- Depois de `off`, as regras do `SKILL.md` ficam na conversa, mas devem ser ignoradas até o próximo `/focus-skill`.
- Ao ligar, o agente roda `scripts/update.sh check`. Só roda `scripts/update.sh apply` se o usuário aceitar.

---

## Outras plataformas

A skill foi feita para o Claude Code. O comando `/focus-skill`, o `$ARGUMENTS` e o `disable-model-invocation` são recursos do Claude Code. Em outros apps do Claude não foi testada.
