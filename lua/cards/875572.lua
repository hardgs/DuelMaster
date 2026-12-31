-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(875572, "Crowley, the Gifted Magistus", function(c)
  c:trigger{
    range = { "hand" },
    speed = 1,
    event = "added_to_hand",
    description = "If this card is added to your hand, except by drawing it: You can Special Summon it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned (except during the Damage Step): You can Fusion Summon 1 \"Magistus\" or \"Invoked\" Fusion Monster from your Extra Deck, using monsters from your hand or field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "magistus", "invoked" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
