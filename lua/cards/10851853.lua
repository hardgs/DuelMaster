-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10851853, "Flowerdino", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you activate a Trap Card or effect, or your opponent activates a Spell Card or effect: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the GY: You can target 3 banished Spells/Traps; place them on the bottom of the appropriate Deck(s) in any order, then draw 1 card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "both", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
