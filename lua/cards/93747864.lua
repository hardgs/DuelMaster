-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93747864, "Desert Sunlight", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "All monsters on your side of the field are changed to face-up Defense Position.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
