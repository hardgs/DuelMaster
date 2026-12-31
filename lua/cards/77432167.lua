-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77432167, "Sun God Unification", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "summoned",
    description = "If you control a monster whose original name is \"The Winged Dragon of Ra\", you can activate this card the turn it was Set. During the Main Phase: You can pay LP so that you only have 100 left; 1 Special Summoned \"The Winged Dragon of Ra\" you control gains ATK/DEF equal to the amount of LP paid (even",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
