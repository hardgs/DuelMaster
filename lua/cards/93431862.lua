-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93431862, "Destiny HERO - Dunker", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can send 1 \"Destiny HERO\" card from your hand to the Graveyard; inflict 500 damage to your opponent.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "destiny hero" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
