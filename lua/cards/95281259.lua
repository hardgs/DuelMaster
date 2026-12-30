-- GENERATED from src/game/scripts/gen/95281259.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(95281259, "The Warrior Returning Alive", function(c)
  c:activate{
    description = "Target 1 warrior monster in your GY; add it to your hand.",
    condition = function(g) return g:grave(g.player).some(function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "warrior")) end) end,
    operation = function(g)
      local pool = g:grave(g.player).filter(function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "warrior")) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Add 1 monster from your GY to your hand" })
      if truthy(#ts) then
        g:toHand(ts)
      end
    end,
  }
end)
