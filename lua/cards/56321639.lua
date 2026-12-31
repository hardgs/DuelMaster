-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56321639, "Spellbook Star Hall", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a \"Spellbook\" Spell Card is activated, place 1 Spell Counter on this card. All Spellcaster-Type monsters you control gain 100 ATK for each Spell Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Spellcaster", kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 100, dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card with Spell Counter(s) is destroyed and sent to the Graveyard: You can add 1 Spellcaster-Type monster from your Deck to your hand, whose Level is less than or equal to the number of Spell Counters that were on this card.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Spellcaster", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
