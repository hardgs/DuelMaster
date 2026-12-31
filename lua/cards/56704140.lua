-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56704140, "Geomancer of the Ice Barrier", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Discard 1 card and declare 1 Attribute. This card cannot be selected as an attack target by monsters with that Attribute. This effect can only be used once while this card is face-up on the field.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
