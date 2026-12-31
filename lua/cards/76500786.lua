-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76500786, "Star Power!!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "During damage calculation, if your Link Monster battles an opponent's monster: Your monster gains ATK equal to the total Levels/Ranks of the monsters it points to x 400, during that damage calculation only. You can only activate 1 \"Star Power!!\" per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
