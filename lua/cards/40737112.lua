-- GENERATED from src/game/scripts/gen/40737112.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(40737112, "Dark Magician of Chaos", function(c)
  c:trigger{
    event = "turn_end",
    description = "End Phase (if Summoned this turn): add 1 Spell from your GY to your hand.",
    condition = function(g) return (truthy((truthy(g.card) and (g.card.onField))) and (g:grave(g.player).some(function(h) return h.isSpell() end))) end,
    limit = { count = 1 },
    operation = function(g)
      local pool = g:grave(g.player).filter(function(h) return h.isSpell() end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Add 1 Spell from your GY to your hand" })
      if truthy(#ts) then
        g:toHand(ts)
      end
    end,
  }
end)
