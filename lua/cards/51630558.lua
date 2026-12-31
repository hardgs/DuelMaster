-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51630558, "Advance Draw", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Tribute 1 face-up Level 8 or higher monster you control; draw 2 cards.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster", levelMin = 8, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
