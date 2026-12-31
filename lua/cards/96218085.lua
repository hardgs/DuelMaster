-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96218085, "Breakthrough!", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 \"Six Samurai\" monster you control. If the selected monster destroys an opponent's monster by battle, \"Great Shogun Shien\" and all \"Six Samurai\" monsters you control can attack your opponent directly during the Battle Phase of this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
