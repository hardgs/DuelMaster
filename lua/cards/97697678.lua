-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97697678, "Flying Saucer Muusik'i", function(c)
  c:ignition{
    range = { "monster" },
    description = "While this card is face-up on the field, you can select and add 1 \"Alien\" card from your Deck to your hand instead of conducting your normal draw during your Draw Phase.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "alien" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
