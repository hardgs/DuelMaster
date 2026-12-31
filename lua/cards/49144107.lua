-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49144107, "Creepy Coney", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Inflict 1000 damage to your opponent for each face-up Normal Monster you control, except Tokens.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
