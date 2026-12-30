-- GENERATED from src/game/scripts/gen/28933734.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(28933734, "Mask of Darkness", function(c)
  c:trigger{
    event = "flipped",
    description = "FLIP: Add 1 matching card from your GY to your hand.",
    operation = function(g)
      local pool = g:grave(g.player).filter(function(h) return h.isTrap() end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Add 1 card from your GY to your hand" })
      if truthy(#ts) then
        g:toHand(ts)
      end
    end,
  }
end)
