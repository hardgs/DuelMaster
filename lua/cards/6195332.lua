-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6195332, "Exstellarknight Constellar Ptolemy \u{3a9}7", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase 2, you can also Xyz Summon \"Exstellarknight Constellar Ptolemy \u{3a9}7\" by using a \"tellarknight\" or \"Constellar\" Xyz Monster you control (transfer its materials).",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "xyz", sel = { t = "search", who = "me", where = "extra", filter = { names = { "exstellarknight constellar ptolemy \u{3c9}7", "tellarknight", "constellar" }, kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While you have 7 or more \"tellarknight\" monsters with different names in your GY and/or banishment, this card gains 2700 ATK/DEF, also it is unaffected by your opponent's activated effects.",
    stat = { atk = 2700, def = 2700 },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can detach any number of materials from this card, then target that many monsters your opponent controls; shuffle them into the Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
