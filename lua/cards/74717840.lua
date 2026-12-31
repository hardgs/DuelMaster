-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74717840, "Landoise's Luminous Moss", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate only if you control a face-up \"Naturia\" monster. The opponent's Effect Monsters cannot activate their effects this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
