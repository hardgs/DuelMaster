-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73680966, "The Beginning of the End", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you have 7 or more DARK monsters in your GY: Banish 5 DARK monsters from your GY; draw 3 cards.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 5, filter = { attribute = "DARK", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 3, who = "me" })
    end,
  }
end)
