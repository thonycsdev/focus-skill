# focus-skill

Skill do Claude Code para estudar com TDAH. Quando ligada, o Claude:

- responde em formato que dá para agir: próxima ação primeiro, passos numerados, até 5 itens por lista
- ensina qualquer assunto: revisa exercícios, dá dicas em níveis, nunca entrega a resposta antes de você tentar
- oferece páginas HTML para visualizar conteúdo quando ajuda

Ela só liga quando você digita `/focus-skill`. Nunca liga sozinha.

## Estrutura

| Arquivo | Para quê |
|---|---|
| `SKILL.md` | Instruções da skill (o Claude lê este arquivo) |
| `assets/page-template.html` | Modelo das páginas HTML de visualização |
| `references/` | Material extra, carregado só quando necessário |

---

## Instalação para usuários

Tempo: cerca de 2 minutos. Precisa do [Claude Code](https://claude.com/claude-code) e do git instalados.

### Opção A: pedir ao Claude (mais fácil)

Abra o Claude Code e cole:

```text
Instale esta skill para todos os meus projetos, seguindo a seção "Instalação para agentes" do README: https://github.com/thonycsdev/focus-skill
```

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

### Atualizar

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

---

## Outras plataformas

A skill foi feita para o Claude Code. O comando `/focus-skill`, o `$ARGUMENTS` e o `disable-model-invocation` são recursos do Claude Code. Em outros apps do Claude não foi testada.
