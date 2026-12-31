-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54178050, "Dragon's Rage", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Dragon-Type monsters you control inflict piercing Battle Damage when they attack a Defense Position monster.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
