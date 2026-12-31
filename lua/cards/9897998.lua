-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9897998, "Gusto Codor", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard: You can Special Summon 1 WIND Psychic-Type monster with 1500 or less DEF from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Psychic", attribute = "WIND", kind = "monster", defMax = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
