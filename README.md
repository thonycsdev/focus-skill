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

Tempo: cerca de 2 minutos. Precisa do [Claude Code](https://claude.com/claude-code) instalado.

### Opção A: para todos os projetos (recomendado)

1. Abra o terminal na pasta deste repositório.
2. Crie a pasta de skills, se ainda não existir:

   ```bash
   mkdir -p ~/.claude/skills
   ```

3. Crie o link para a skill:

   ```bash
   ln -s "$PWD" ~/.claude/skills/focus-skill
   ```

4. Abra uma sessão nova do Claude Code e digite `/focus-skill`.

Com link simbólico, qualquer mudança neste repositório vale na hora. Não precisa reinstalar.

### Opção B: só em um projeto

Rode dentro da pasta do projeto onde você quer usar a skill. Troque `/caminho/para/focus-skill` pelo caminho deste repositório:

```bash
mkdir -p .claude/skills
```

```bash
ln -s /caminho/para/focus-skill .claude/skills/focus-skill
```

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

### Desinstalar

```bash
rm ~/.claude/skills/focus-skill
```

Isso apaga só o link. Os arquivos deste repositório continuam onde estão.

---

## Instalação para agentes

Instruções para um agente de IA (Claude Code ou outro) instalar esta skill a pedido do usuário.

### Regras

- Instale só se o usuário pediu.
- Não sobrescreva nada. Se o destino já existe, pare e pergunte ao usuário.
- Prefira link simbólico a cópia, para que atualizações do repositório valham na hora.
- Não edite `SKILL.md` durante a instalação.

### Passos

1. Defina `SRC` como o caminho absoluto deste repositório (a pasta que contém este README e o `SKILL.md`).
2. Escolha o destino:
   - todos os projetos: `DEST="$HOME/.claude/skills/focus-skill"`
   - um projeto só: `DEST="<raiz do projeto>/.claude/skills/focus-skill"`
3. Confira que a origem é válida:

   ```bash
   test -f "$SRC/SKILL.md" && grep -q '^name: focus-skill$' "$SRC/SKILL.md"
   ```

4. Confira que o destino está livre. Se já existir, pare e pergunte ao usuário:

   ```bash
   test ! -e "$DEST" && test ! -L "$DEST"
   ```

5. Instale:

   ```bash
   mkdir -p "$(dirname "$DEST")" && ln -s "$SRC" "$DEST"
   ```

6. Verifique:

   ```bash
   test -f "$DEST/SKILL.md" && echo "focus-skill instalada em $DEST"
   ```

7. Diga ao usuário: "Instalada. Abra uma sessão nova e digite `/focus-skill`."

### Como a skill se comporta (para agentes)

- `disable-model-invocation: true`: o agente nunca deve ligar a skill sozinho. Só o usuário liga, com `/focus-skill`.
- O argumento (`on`, `off` ou vazio) chega como `$ARGUMENTS`. `off` desliga; qualquer outro valor liga.
- Depois de `off`, as regras do `SKILL.md` ficam na conversa, mas devem ser ignoradas até o próximo `/focus-skill`.

---

## Outras plataformas

A skill foi feita para o Claude Code. O comando `/focus-skill`, o `$ARGUMENTS` e o `disable-model-invocation` são recursos do Claude Code. Em outros apps do Claude não foi testada.
