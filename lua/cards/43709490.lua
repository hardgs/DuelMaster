-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43709490, "Myutant GB-88", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's Main Phase, if \"Myutant Evolution Lab\" is in your Field Zone (Quick Effect): You can Special Summon this card from your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned during your opponent's turn: You can Tribute this card, then banish 1 card from your hand or face-up field; Special Summon 1 of your Level 8 \"Myutant\" monsters that is banished or in your GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "banished" }, filter = { names = { "myutant" }, kind = "monster", level = 8 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
