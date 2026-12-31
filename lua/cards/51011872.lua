-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51011872, "Trickstar Crimson Heart", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 \"Trickstar\" card; both players draw 1 card, but if your LP was at least 2000 higher than your opponent's when this effect was activated, you draw 2 cards instead.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "trickstar" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "both" })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
