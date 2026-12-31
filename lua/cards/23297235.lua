-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23297235, "Flamvell Firedog", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle and sends it to the GY: You can Special Summon 1 FIRE monster with 200 or less DEF from your Deck, except \"Flamvell Firedog\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "FIRE", kind = "monster", defMax = 200 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
