-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69832741, "Spirit Elimination", function(c)
  c:quick{
    range = { "hand", "set" },
    speed = 3,
    description = "When monsters in the Graveyard are removed from play, remove monsters on your side of the field from play as substitutes. This card remains active until the end of the turn that it is activated. The substitutes remain removed from play.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
