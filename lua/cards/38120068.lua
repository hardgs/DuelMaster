-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38120068, "Trade-In", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 1 Level 8 monster; draw 2 cards.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { kind = "monster", level = 8 } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
