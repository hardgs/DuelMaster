-- GENERATED from src/game/scripts/gen/43586926.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(43586926, "Twin-Headed Behemoth", function(c)
  c:trigger{
    event = "phase_start",
    range = { "grave" },
    description = "End Phase (if destroyed this turn): Special Summon this card from your GY with 1000 ATK/DEF.",
    condition = function(g) return ((((g.event.phase == "end") and (g.event.player == g.player)) and (g.card.location == "grave")) and (g:freeMonsterZones(g.player) > 0)) end,
    limit = { count = 1 },
    operation = function(g)
      g:specialSummon(g.card)
      g:modifyStat(g.card, { setAtk = 1000, setDef = 1000 }, { duration = "permanent" })
    end,
  }
end)
