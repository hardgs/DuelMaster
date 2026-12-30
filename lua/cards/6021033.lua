-- GENERATED from src/game/scripts/gen/6021033.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(6021033, "Doomkaiser Dragon", function(c)
  c:trigger{
    event = "special_summoned",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))) end,
    description = "When this card is Special Summoned: Special Summon 1 zombie monster from your opponent's GY to your field.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and g:grave(g:opponentOf(g.player)).some(function(h) return h.isMonster() end)) end,
    operation = function(g)
      local pool = g:grave(g:opponentOf(g.player)).filter(function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "zombie")) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon from opponent's GY" })
      if truthy(#ts) then
        g:specialSummon(ts[1], { player = g.player })
      end
    end,
  }
end)
