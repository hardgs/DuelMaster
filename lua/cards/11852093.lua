-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11852093, "D/D/D Alfred the Divine Sage King", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Fusion Summon 1 \"D/D/D\" Fusion Monster from your Extra Deck, by shuffling its materials from your hand, field and/or banishment into the Deck.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "d/d/d" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "deck", "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished: You can target \"Dark Contract\" Continuous Spells/Traps in your GY and/or banishment, up to the number of \"D/D/D\" monsters you control; place them face-up on your field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "dark contract", "d/d/d" }, kind = "spelltrap", isContinuous = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
