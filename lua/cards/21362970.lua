-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21362970, "Beast Striker", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can discard 1 card to Special Summon 1 \"Moja\" from your Deck.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { names = { "moja" } } })
    end,
  }
end)
