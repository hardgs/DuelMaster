-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18756904, "White Elephant's Gift", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send 1 face-up non-Effect Monster you control to the GY; draw 2 cards.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { kind = "monster", isEffect = true, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
