-- GENERATED from src/game/scripts/gen/63288573.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(63288573, "Sky Striker Ace - Kagari", function(c)
  c:trigger{
    event = "special_summoned",
    description = "If this card is Special Summoned: add 1 \"sky striker\" Spell from your GY to your hand.",
    condition = function(g) return (truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and (g:grave(g.player).some(function(h) return (h.isSpell() and h.name.toLowerCase().includes("sky striker")) end))) end,
    operation = function(g)
      local pool = g:grave(g.player).filter(function(h) return (h.isSpell() and h.name.toLowerCase().includes("sky striker")) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Add 1 Spell from GY" })
      if truthy(#ts) then
        g:toHand(ts)
      end
    end,
  }
end)
