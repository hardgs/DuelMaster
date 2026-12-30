-- GENERATED from src/game/scripts/gen/87871125.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(87871125, "Salamangreat Sunlight Wolf", function(c)
  c:trigger{
    event = "special_summoned",
    description = "If a monster is Summoned to a zone this card points to: add 1 FIRE monster from your GY to your hand.",
    condition = function(g) return g:grave(g.player).some(function(h) return (h.isMonster() and (tostring((truthy(h.attribute) and h.attribute or (""))).toLowerCase() == "fire")) end) end,
    limit = { count = 1 },
    operation = function(g)
      local pool = g:grave(g.player).filter(function(h) return (h.isMonster() and (tostring((truthy(h.attribute) and h.attribute or (""))).toLowerCase() == "fire")) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Add 1 FIRE monster to your hand" })
      if truthy(#ts) then
        g:toHand(ts)
      end
    end,
  }
end)
