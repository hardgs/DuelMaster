-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44913552, "Timeater", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card destroys an opponent's monster by battle: Your opponent skips their next Main Phase 1.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
