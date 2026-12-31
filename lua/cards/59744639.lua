-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59744639, "Windstorm of Etaqua", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Change the battle positions of all face-up monsters your opponent controls.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
