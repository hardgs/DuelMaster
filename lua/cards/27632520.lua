-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27632520, "Fairy Tail - Wiccat", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can detach up to 2 materials from this card; send \"Fairy Tail\" cards from your Deck to the GY, equal to the number detached.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "fairy tail" }, race = "Fairy" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    description = "If this card is in your GY (Quick Effect): You can target 1 \"Fairy Tail\" monster you control whose original Attribute is LIGHT; Special Summon this card, and if you do, send that monster to the GY.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "fairy tail" }, race = "Fairy", attribute = "LIGHT", kind = "monster" } })
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
