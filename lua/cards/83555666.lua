-- GENERATED from src/game/scripts/gen/83555666.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(83555666, "Ring of Destruction", function(c)
  c:activate{
    speed = 2,
    description = "Target 1 face-up opponent monster: destroy it and inflict damage equal to its ATK to both players (approximation).",
    condition = function(g) return (#g:monsters(g:opponentOf(g.player)).filter(function(h) return not truthy(h.raw.faceDown) end) > 0) end,
    operation = function(g)
      local pool = g:monsters(g:opponentOf(g.player)).filter(function(h) return not truthy(h.raw.faceDown) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Target 1 monster" })
      if not truthy(#ts) then
        return
      end
      local atk = tonumber((truthy(ts[1].baseAtk) and ts[1].baseAtk or (0)))
      g:destroy(ts[1])
      g:damage(g:opponentOf(g.player), atk)
      g:damage(g.player, atk)
    end,
  }
end)
