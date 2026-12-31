-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68400115, "The Emperor's Holiday", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Negate all Equip Card effects on the field.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
