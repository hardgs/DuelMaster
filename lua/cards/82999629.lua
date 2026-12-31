-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82999629, "Umiiruka", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Increase the ATK of all WATER monsters by 500 points and decrease their DEF by 400 points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
