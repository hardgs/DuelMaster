-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46572756, "R-Genex Ultimum", function(c)
  c:ignition{
    range = { "grave" },
    description = "When this face-up card on the field is destroyed and sent to the Graveyard, you can select 2 \"Genex\" monsters from your Graveyard, and return them to the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
