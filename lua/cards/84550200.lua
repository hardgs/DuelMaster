-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84550200, "Sonic Jammer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Your opponent cannot activate any Spell Cards until the end of the End Phase of the next turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
