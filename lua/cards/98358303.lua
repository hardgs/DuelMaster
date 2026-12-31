-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98358303, "Serene Psychic Witch", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card on the field is destroyed and sent to the Graveyard: You can banish 1 Psychic-Type monster with 2000 or less ATK from your Deck.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Psychic", kind = "monster", atkMax = 2000 }, n = { min = 1, max = 1 } } })
    end,
  }
end)
