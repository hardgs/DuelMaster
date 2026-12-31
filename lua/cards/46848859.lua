-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46848859, "Carrierroid", function(c)
  c:ignition{
    range = { "monster" },
    description = "When an opponent activates a card's effect that targets and destroys a Spell or Trap Card(s) you control, you can discard 1 card to negate its activation and destroy the card.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
