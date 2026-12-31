-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75252099, "Bird of Roses", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this face-up Attack Position card is destroyed by battle with an opponent's attacking monster and sent to the Graveyard, you can Special Summon 2 Plant-Type Tuner monsters from your Deck in face-up Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Plant", kind = "monster", isTuner = true }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
