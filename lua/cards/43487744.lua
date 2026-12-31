-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43487744, "White Hole", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "destroyed",
    description = "When your opponent activates \"Dark Hole\": Monsters you control cannot be destroyed by that \"Dark Hole's\" effect.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
