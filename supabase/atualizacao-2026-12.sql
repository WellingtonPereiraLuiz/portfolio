-- ════════════════════════════════════════════════════════════════════════
-- Atualização de 02/12/2026 — conteúdo que está no ar (Supabase)
--
-- Rode UMA vez no SQL Editor do Supabase (New query → colar → Run).
--   • Prefeitura: Abr 2026 — Out 2026 (saída em 26/10/2026)
--   • ILYSYN Systems: contratado como Desenvolvedor de Software
--   • Bio: cita a ILYSYN e usa {idade} (calculada pelo js/app.js)
--   • Projeto "Casa Nossa Imobiliária" → "Template Imobiliária"
--
-- Só troca textos que estão exatamente como no seed.sql; o que você já tiver
-- mudado pelo painel fica como está. A versão anterior vai para o Histórico
-- do painel, então dá para desfazer.
-- ════════════════════════════════════════════════════════════════════════
update public.portfolio_content
set data = (
  replace(replace(replace(replace(replace(replace(replace(replace(replace(data::text,
    $t$tenho 21 anos, estudante de Análise e Desenvolvimento de Sistemas (ADS) no IFRO e estagiário na Prefeitura de Ariquemes.$t$,
    $t$tenho {idade} anos, sou desenvolvedor de software na ILYSYN Systems e estudante de Análise e Desenvolvimento de Sistemas (ADS) no IFRO.$t$),
    $t$I'm Wellington, 21, a Systems Analysis and Development student at IFRO and an intern at Ariquemes City Hall.$t$,
    $t$I'm Wellington, {idade}, a software developer at ILYSYN Systems and a Systems Analysis and Development student at IFRO.$t$),
    $t$Desenvolvedor — Período de Avaliação$t$,
    $t$Desenvolvedor de Software$t$),
    $t$Developer — Trial Period$t$,
    $t$Software Developer$t$),
    $t$Período de avaliação de 3 meses para contratação como desenvolvedor: desenvolvimento assistido por IA e prospecção de clientes.$t$,
    $t$Contratado como desenvolvedor após o período de avaliação: sites e sistemas para clientes, documentação e prospecção.$t$),
    $t$3-month trial period toward a developer position: AI-assisted development and client prospecting.$t$,
    $t$Hired as a developer after the trial period: websites and systems for clients, documentation and prospecting.$t$),
    $t$Abr 2026 — Presente$t$,
    $t$Abr 2026 — Out 2026$t$),
    $t$Apr 2026 — Present$t$,
    $t$Apr 2026 — Oct 2026$t$),
    $t$Casa Nossa Imobiliária$t$,
    $t$Template Imobiliária$t$)
)::jsonb
where id = 1;

-- Conferência: deve mostrar a bio nova, os cargos e o nome do projeto.
select
  data #>> '{personal,bio,pt}' as bio,
  (select string_agg(c->>'company' || ': ' || (c#>>'{role,pt}') || ' (' || (c#>>'{period,pt}') || ')', ' | ')
     from jsonb_array_elements(data->'career') c) as carreira,
  (select string_agg(p->>'title', ', ') from jsonb_array_elements(data->'projects') p) as projetos
from public.portfolio_content
where id = 1;
