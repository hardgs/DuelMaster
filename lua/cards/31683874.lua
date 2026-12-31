-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31683874, "Fortune Fairy Ann", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When you draw this card: You can reveal it; Special Summon it from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned from the hand: You can banish 1 Spellcaster monster from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Spellcaster", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
