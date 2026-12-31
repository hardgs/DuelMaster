-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14391625, "Visas Samsara", function(c)
  c:ignition{
    range = { "hand", "grave", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target any number of your \"Visas\" monsters that are banished, in your GY, and/or on your field; shuffle those \"Visas\" monsters into the Deck, and if you do, Special Summon this card from your hand, and if you do that, it gains 400 ATK for each monster you shuffled with a different original n",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = { "grave", "banished" }, who = "me", filter = { names = { "visas" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "visas" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 400, dur = "end_turn" })
    end,
  }
end)
