-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18161786, "Mystic Plasma Zone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Increase the ATK of all DARK monsters by 500 points and decreases their DEF by 400 points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
