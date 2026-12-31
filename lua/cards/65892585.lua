-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65892585, "Gold Pride - Chariot Carrie", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can detach 1 material from this card; add 1 \"Gold Pride\" Spell from your Deck to your hand, then if your LP are lower than your opponent's, you can send 1 \"Gold Pride\" monster from your Deck to the GY.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gold pride" }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "gold pride" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
