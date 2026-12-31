-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95096437, "Secrets of the Gallant", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 Normal Monster you control. When the selected monster inflicts Battle Damage to your opponent this turn, your opponent discards 2 random cards.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
