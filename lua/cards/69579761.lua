-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69579761, "Des Koala", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Inflict 400 damage to your opponent for each card in their hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 400, who = "opponent" })
    end,
  }
end)
