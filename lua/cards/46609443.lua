-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46609443, "Chaos-End Master", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard, you can Special Summon 1 Level 5 or higher monster with 1600 or less ATK from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMin = 5, atkMax = 1600 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
