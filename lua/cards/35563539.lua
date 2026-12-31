-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35563539, "Mystical Refpanel", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a Spell Card that targets 1 player is activated. The effect of that Spell Card is applied to the other player instead.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
