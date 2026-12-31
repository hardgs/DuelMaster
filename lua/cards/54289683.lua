-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54289683, "Power Capsule", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 face-up \"Victory Viper XX03\" you control to activate this card. Select 1 effect of \"Victory Viper XX03\", and apply it as this card's effect.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
