-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72405967, "Royal Tribute", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "activated",
    description = "If you control \"Necrovalley\": Both players discard any monsters in their hands.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
