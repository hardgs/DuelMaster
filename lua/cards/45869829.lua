-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45869829, "Quick Booster", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 Quick-Play Spell in your GY, except \"Quick Booster\"; shuffle that target into the Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "quick booster" }, kind = "spell", isQuickPlay = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If this card you control is destroyed by your opponent's card and sent to your GY: You can add 1 Quick-Play Spell from your Deck to your hand, except \"Quick Booster\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spell", isQuickPlay = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
