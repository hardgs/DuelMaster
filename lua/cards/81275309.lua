-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81275309, "General Raiho of the Ice Barrier", function(c)
  c:ignition{
    range = { "monster" },
    description = "When an effect resolves that was activated by an Effect Monster that was on your opponent's side of the field, they must discard 1 card or the effect is negated (their choice).",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
