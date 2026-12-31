-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1073952, "Magic Planter", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send 1 face-up Continuous Trap you control to the GY; draw 2 cards.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { kind = "trap", isContinuous = true, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
