-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93730409, "Whirlwind Weasel", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Your opponent cannot activate any Spell or Trap Cards for the rest of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
