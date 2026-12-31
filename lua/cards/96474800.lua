-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96474800, "Magic Deflector", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "For the rest of this turn, negate all Equip, Field, Continuous and Quick-Play Spell Card effects on the field.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
