-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72453068, "Loss Time", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "activated",
    description = "If your opponent's LP is 4000 or higher, your LP become 1000 less than theirs. You can only activate 1 \"Loss Time\" per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
