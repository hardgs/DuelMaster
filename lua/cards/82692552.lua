-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82692552, "Coralianectes, the Luminous Cradle Dragon", function(c)
  c:trigger{
    range = { "hand" },
    speed = 1,
    event = "added_to_hand",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is added to your hand, except by drawing it: You can reveal this card and 1 WATER monster in your hand; Special Summon both, also you cannot Special Summon for the rest of this turn, except WATER monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
