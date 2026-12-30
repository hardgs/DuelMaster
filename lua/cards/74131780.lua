-- GENERATED from src/game/scripts/gen/74131780.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(74131780, "Exiled Force", function(c)
  c:ignition{
    description = "Tribute this card: destroy 1 monster on the field.",
    condition = function(g) return (#g:monsters("both").filter(function(h) return (h.uid ~= g.card.uid) end) > 0) end,
    limit = { count = 1 },
    cost = function(g)
      g:sendToGrave(g.card, { reason = "tribute" })
    end,
    operation = function(g)
      local pool = g:monsters("both").filter(function(h) return not truthy(h.raw.faceDown) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Destroy 1 monster" })
      if truthy(#ts) then
        g:destroy(ts)
      end
    end,
  }
end)
