-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69164989, "Rikka Glamour", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When you activate this card, you can also Tribute 1 Plant monster; add 1 \"Rikka\" monster from your Deck to your hand, then, if you Tributed a monster when you activated this card, add 1 Plant monster, with the same original Level as that \"Rikka\" monster but a different name, from your Deck to your h",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Plant", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "rikka" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "rikka" }, race = "Plant", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
