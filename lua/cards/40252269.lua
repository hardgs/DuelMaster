-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40252269, "Magician's Restage", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can target 1 Level 3 or lower Spellcaster-Type monster in your Graveyard; Special Summon it. This effect can only be used once while this card is face-up on the field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Spellcaster", kind = "monster", levelMax = 3 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the Graveyard: You can add 1 \"Magician\" Continuous Spell Card from your Deck to your hand, except \"Magician's Restage\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "magician" }, kind = "spell", isContinuous = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
