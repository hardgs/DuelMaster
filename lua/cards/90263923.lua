-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90263923, "Leeching the Light", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 face-up LIGHT monster your opponent controls. All face-up Attack Position monsters you control gain ATK equal to the ATK of the selected monster, until the End Phase.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
