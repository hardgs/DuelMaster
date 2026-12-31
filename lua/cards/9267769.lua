-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9267769, "Flashbang", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only after damage calculation when a monster your opponent controls made a direct attack. It is now the End Phase of this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
