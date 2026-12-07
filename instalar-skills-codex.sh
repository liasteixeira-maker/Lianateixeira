#!/usr/bin/env bash
# Instala, em escopo de USUARIO (~/.agents/skills), as skills revisadas em 2026-12-06.
# Cada fonte esta fixada no commit que foi auditado. Nao altera nenhum projeto.
# Uso: bash instalar-skills-codex.sh [--com-agent-browser-cli] [--orcamento-skills]
set -euo pipefail
SKILLS_CLI="skills@1.10.1"   # github.com/vercel-labs/skills
G=https://github.com

add() {  # add <url> [nome-da-skill|'*']
  local url="$1" sel="${2:-}"
  if [[ -n "$sel" && "$sel" != "*" && -f "$HOME/.agents/skills/$sel/SKILL.md" ]]; then
    echo "= $sel ja instalada, pulando (evita duplicata)"; return; fi
  echo "+ $url ${sel}"
  if [[ -n "$sel" ]]; then npx -y "$SKILLS_CLI" add "$url" -s "$sel" -g -a codex -y
  else npx -y "$SKILLS_CLI" add "$url" -g -a codex -y; fi
}

# 1. Superpowers (15 skills, inclui test-driven-development = item 8 "TDD")
add "$G/obra/superpowers/tree/22f0b463e7a5e579904dd6211a520321035526f7/skills" '*'
# 2-3. Anthropic
add "$G/anthropics/skills/tree/c82f95bc9d46711013adb11f692bcd915f559ce0/skills/frontend-design" frontend-design
add "$G/anthropics/skills/tree/c82f95bc9d46711013adb11f692bcd915f559ce0/skills/webapp-testing" webapp-testing
# 4. Vercel React Best Practices
add "$G/vercel-labs/agent-skills/tree/5a37a6329fbad3666c3207392a6a7c0110e92efb/skills/react-best-practices" vercel-react-best-practices
# 5 e 9. Matt Pocock
add "$G/mattpocock/skills/tree/3e16bfae7f8810fc16e49adce5e7fe0773c79762/skills/productivity/grill-me" grill-me
add "$G/mattpocock/skills/tree/3e16bfae7f8810fc16e49adce5e7fe0773c79762/skills/engineering/improve-codebase-architecture" improve-codebase-architecture
# Dependências: grill-me e improve-codebase-architecture chamam estas skills por nome
add "$G/mattpocock/skills/tree/3e16bfae7f8810fc16e49adce5e7fe0773c79762/skills/productivity/grilling" grilling
add "$G/mattpocock/skills/tree/3e16bfae7f8810fc16e49adce5e7fe0773c79762/skills/engineering/codebase-design" codebase-design
add "$G/mattpocock/skills/tree/3e16bfae7f8810fc16e49adce5e7fe0773c79762/skills/engineering/domain-modeling" domain-modeling
add "$G/mattpocock/skills/tree/3e16bfae7f8810fc16e49adce5e7fe0773c79762/skills/engineering/setup-matt-pocock-skills" setup-matt-pocock-skills
# 6. Find Skills
add "$G/vercel-labs/skills/tree/71e158fd4abf3aa2f1c9d51d06e83d74a1cfa862/skills/find-skills" find-skills
# 7. Agent Browser (repositorio oficial: vercel-labs/agent-browser)
add "$G/vercel-labs/agent-browser/tree/f5457eab66a1f086deb6a0052bad0df7003a9b96/skills/agent-browser" agent-browser
# 11. Prospectar Empresas Locais
add "$G/elisamarribeiro11-alt/prospectar-empresas-locais/tree/81784d1fa3e44c19b192ae14d1db20384964af59/.agents/skills/prospectar-empresas-locais" prospectar-empresas-locais
# 10. skill-creator (openai/codex): NAO instalado de proposito. O Codex ja o embute como
#     skill de sistema em ~/.codex/skills/.system/skill-creator (copia identica).

# ---- Lote 2 (2026-12-06): selecao enxuta dos "30 plugins", so skills, sem hooks/MCP ----
add "https://github.com/mattpocock/skills/tree/3e16bfae7f8810fc16e49adce5e7fe0773c79762/skills/engineering/to-spec" to-spec
add "https://github.com/mattpocock/skills/tree/3e16bfae7f8810fc16e49adce5e7fe0773c79762/skills/engineering/to-tickets" to-tickets
add "https://github.com/DietrichGebert/ponytail/tree/ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10/skills/ponytail" ponytail
add "https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/tree/10c940056cce709c05df020b40e7113d62b3a30e/.claude/skills/ui-ux-pro-max" ui-ux-pro-max
add "https://github.com/Leonxlnx/taste-skill/tree/952435f63acece7d2fcb4b4d3c1786c1c43603e0/skills/taste-skill" design-taste-frontend
add "https://github.com/pbakaus/impeccable/tree/2c8eadfe116fd49e53ac8bc7e0b90495758335e5/plugin/skills/impeccable" impeccable
add "https://github.com/tt-a1i/archify/tree/fb0725dfe2e5d9d43155c09e78d1cc6f4ab2ac0f/archify" archify
add "https://github.com/cathrynlavery/diagram-design/tree/bba73a8115d619bf7b48256b1bf81d5351f26463/skills/diagram-design" diagram-design
add "https://github.com/safishamsi/graphify/tree/da1245e367935c31d41d6ec99d9d9b6f6f213134/skills/graphify" graphify
add "https://github.com/Panniantong/Agent-Reach/tree/8d9ecc1f5521fe7d223cde782aaa4005695e2671/agent_reach/skill" agent-reach
add "https://github.com/chopratejas/headroom/tree/d72e56fbbc58373058f89fd8476604e6f1baaefa/skills/headroom" headroom
add "https://github.com/mvanhorn/last30days-skill/tree/f9dadcaf1797cf5ed38f2c1eb50841f37c2d46c7/skills/last30days" last30days
add "https://github.com/anthropics/skills/tree/c82f95bc9d46711013adb11f692bcd915f559ce0/skills/docx" docx
add "https://github.com/anthropics/skills/tree/c82f95bc9d46711013adb11f692bcd915f559ce0/skills/xlsx" xlsx
add "https://github.com/anthropics/skills/tree/c82f95bc9d46711013adb11f692bcd915f559ce0/skills/pptx" pptx
add "https://github.com/anthropics/skills/tree/c82f95bc9d46711013adb11f692bcd915f559ce0/skills/pdf" pdf
add "https://github.com/heygen-com/hyperframes/tree/04e81572accb6a11736c35d8c4aa2842a8e14338/skills/hyperframes" hyperframes
add "https://github.com/heygen-com/hyperframes/tree/04e81572accb6a11736c35d8c4aa2842a8e14338/skills/hyperframes-cli" hyperframes-cli
add "https://github.com/hugohe3/ppt-master/tree/5f2ce775eec40082777c20f5d519ea2b6907fd38/skills/ppt-master" ppt-master
add "https://github.com/blader/humanizer/tree/a32f24407364c74c812b43c15926d638bee1e072" humanizer
add "https://github.com/coreyhaines31/marketingskills/tree/b985a4d730746020a35e0cc5b40b41ce09b296d4/skills/copywriting" copywriting
add "https://github.com/coreyhaines31/marketingskills/tree/b985a4d730746020a35e0cc5b40b41ce09b296d4/skills/copy-editing" copy-editing
add "https://github.com/coreyhaines31/marketingskills/tree/b985a4d730746020a35e0cc5b40b41ce09b296d4/skills/seo-audit" seo-audit
add "https://github.com/coreyhaines31/marketingskills/tree/b985a4d730746020a35e0cc5b40b41ce09b296d4/skills/ai-seo" ai-seo
add "https://github.com/affaan-m/everything-claude-code/tree/4adeee6732a12d1540f49a4d50a38ce8c97f9a53/skills/security-review" security-review
add "https://github.com/forrestchang/andrej-karpathy-skills/tree/2c606141936f1eeef17fa3043a72095b4765b9c2/skills/karpathy-guidelines" karpathy-guidelines
add "https://github.com/JuliusBrussee/caveman/tree/c1b12c1771c2314a7f2ea0ec7d503f50e323f6c4/skills/caveman" caveman
add "https://github.com/ayghri/i-have-adhd/tree/cac5dd3efd9edbc241056c5059e0d7cf6da89311/skills/i-have-adhd" i-have-adhd

# Opcional: aumenta o espaco da lista de skills no contexto (padrao = 2% da janela; teto 10000).
if [[ " $* " == *" --orcamento-skills "* ]]; then
  CFG="${CODEX_HOME:-$HOME/.codex}/config.toml"; mkdir -p "$(dirname "$CFG")"; touch "$CFG"
  if grep -q '^\[skills\]' "$CFG"; then echo "! [skills] ja existe em $CFG: ajuste max_context_tokens manualmente"
  else printf '\n[skills]\nmax_context_tokens = 8000\n' >> "$CFG"; echo "+ [skills] max_context_tokens = 8000 em $CFG"; fi
fi

if [[ " $* " == *" --com-agent-browser-cli "* ]]; then
  npm i -g agent-browser@0.45.0 && agent-browser install   # baixa o Chrome for Testing
fi
echo "Pronto. Verifique com: node verificar-skills-codex.mjs"
