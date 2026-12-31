-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67646312, "Searchlightman", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Your opponent cannot Set (or flip face-down) any cards for the rest of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
