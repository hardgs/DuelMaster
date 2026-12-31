-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19048328, "Chaofeng, Phantom of the Yang Zing", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this Synchro Summoned card is destroyed by battle or card effect and sent to the Graveyard: You can add 1 Tuner monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a monster(s) your opponent controls is destroyed by battle or card effect: You can Special Summon 1 Wyrm-Type monster from your Deck, in Defense Position, whose original Attribute matches the original Attribute that 1 of those destroyed monsters had on the field.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Wyrm", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
