-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45809008, "Destiny Draw", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 1 \"Destiny HERO\" card; draw 2 cards.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "destiny hero" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
