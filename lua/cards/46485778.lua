-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46485778, "Poissonniere de Nouvelles", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a Ritual Monster: You can target 1 monster on the field; Special Summon this card, then change that monster's battle position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can activate 1 of these effects; \u{25cf} Add 1 Level 1 Ritual Monster or 1 \"Recipe\" card from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Banish any number of \"Recipe\" cards from your GY and Special Summon 1 \"Nouvelles" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = { "grave", "banished", "hand" }, filter = { names = { "recipe", "nouvelles" }, kind = "monster", isRitual = true }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
