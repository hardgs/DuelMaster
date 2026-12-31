-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53193261, "Wattkey", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Face-up \"Watt\" monsters you control can attack your opponent directly this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
