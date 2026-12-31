-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57346400, "Guard Dog", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Your opponent cannot Special Summon for the rest of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", kind = "summon" })
    end,
  }
end)
