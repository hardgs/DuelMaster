-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81611932, "Rikka Moonlit Waters", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When you activate this card, you can also Tribute 1 Plant monster; take 2 \"Rikka\" monsters with the same Level but different names from your Deck, add 1 of them to your hand, and send the other to the GY. If you Tributed a monster at activation, your opponent cannot target \"Rikka\" monsters you contr",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Plant", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
