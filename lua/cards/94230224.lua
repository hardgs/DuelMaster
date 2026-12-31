-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94230224, "Needle Ball", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: You can pay 2000 Life Points to inflict 1000 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
