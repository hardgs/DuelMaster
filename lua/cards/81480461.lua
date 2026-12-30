-- GENERATED from src/game/scripts/gen/81480461.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(81480461, "Barrel Dragon", function(c)
  c:ignition{
    description = "Once per turn: target 1 opponent monster; toss 3 coins, destroy it on 2+ heads.",
    condition = function(g) return (#g:monsters(g:opponentOf(g.player)) > 0) end,
    limit = { count = 1 },
    operation = function(g)
      local pool = g:monsters(g:opponentOf(g.player))
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Target 1 opponent monster" })
      if not truthy(#ts) then
        return
      end
      local heads = #({ g:random(2), g:random(2), g:random(2) }).filter(function(x) return (x == 0) end)
      g:log((("Coins: " .. heads) .. " heads"))
      if (heads >= 2) then
        g:destroy(ts[1])
      else
        g:log("The monster survived.")
      end
    end,
  }
end)
