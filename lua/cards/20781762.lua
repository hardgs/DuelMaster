-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20781762, "Rock Bombardment", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Send 1 Rock monster from your Deck to the GY; inflict 500 damage to your opponent.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { race = "Rock", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
