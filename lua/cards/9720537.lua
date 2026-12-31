-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9720537, "Owner's Seal", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Return control of all monsters on the field to their original owners.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
