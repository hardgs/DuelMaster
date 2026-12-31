-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33396948, "Exodia the Forbidden One", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If you have \"Right Leg of the Forbidden One\", \"Left Leg of the Forbidden One\", \"Right Arm of the Forbidden One\" and \"Left Arm of the Forbidden One\" in addition to this card in your hand, you win the Duel.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
