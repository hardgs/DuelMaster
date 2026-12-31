-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29389368, "Nutrient Z", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During damage calculation, when you are about to take 2000 or more battle damage: Gain 4000 LP first.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
