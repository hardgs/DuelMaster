-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(691925, "Solar Recharge", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 1 \"Lightsworn\" monster; draw 2 cards, then send the top 2 cards of your Deck to the GY.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "lightsworn" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
      kit.op(g, { op = "mill", who = "me", n = 2 })
    end,
  }
end)
