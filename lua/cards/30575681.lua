-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30575681, "Noble Knight Bedwyr", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Normal or Special Summoned: You can send 1 \"Noble Arms\" Equip Spell Card from your Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "noble arms" }, kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can target 1 \"Noble Arms\" Equip Spell Card and 1 appropriate monster on the field; equip that Equip Spell Card to that appropriate monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { names = { "noble arms" }, kind = "spell" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
