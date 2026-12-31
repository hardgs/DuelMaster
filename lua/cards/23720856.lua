-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23720856, "Zubababancho Gagagacoat", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Zubaba\" or \"Gagaga\" monster except \"Zubababancho Gagagacoat\", while this card is in your hand: You can Special Summon this card.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "zubaba", "gagaga", "zubababancho gagagacoat" }, kind = "monster" } }, g) > 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Gogogo\" or \"Dododo\" monster in your GY; Special Summon it, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Xyz Monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "gogogo", "dododo" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
