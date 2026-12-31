-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52503575, "Final Attack Orders", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "All face-up monsters on the field are changed to Attack Position and their battle positions cannot be changed.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
