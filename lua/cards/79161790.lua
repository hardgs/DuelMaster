-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79161790, "Inverse Universe", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Switch the ATK and DEF of all face-up Effect Monsters on the field.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
