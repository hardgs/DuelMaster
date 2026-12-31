-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2618725, "GMX Partner Selandea", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal this card in your hand; Special Summon 1 \"GMX\" monster or 1 Dinosaur monster from your hand, also you can only attack directly with \"GMX\" monsters for the rest of this turn.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "gmx" }, race = "Dinosaur", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned by a monster effect: You can Special Summon 1 Level 4 or lower \"GMX\" or Dinosaur monster from your hand, GY, or banishment in Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "gmx" }, race = "Dinosaur", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
