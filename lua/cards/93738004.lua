-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93738004, "Sagitta, Maverick Fur Hire", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can inflict 500 damage to your opponent for each monster \"Fur Hire\" you control with a different name, except \"Sagitta, Maverick Fur Hire\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
