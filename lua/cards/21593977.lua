-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21593977, "Makyura the Destructor", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is sent from the Monster Zone to the GY: You can activate 1 Trap Card from your hand this turn. You can only use this effect of \"Makyura the Destructor\" once per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
