-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14291024, "Gradius' Option", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card cannot be Normal Summoned or Set. This monster can only be Special Summoned by selecting 1 face-up \"Gradius\" on your side of the field. The ATK and DEF of this card becomes the same as the ATK and DEF of the selected \"Gradius\". If the selected \"Gradius\" is removed from the field, destroy t",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
