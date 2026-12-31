-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2833249, "D. Tribe", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "All monsters on your side of the field are treated as Dragon-Type until the End Phase of this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
