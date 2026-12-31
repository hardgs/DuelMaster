-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26293219, "Burning Skull Head", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "When this card is Special Summoned from your hand, inflict 1000 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
