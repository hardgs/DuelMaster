-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41516133, "Super B.E.S. Metal Slave", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send up to 5 Level 10 or lower \"B.E.S.\" monsters with different names from your hand and/or Deck to the GY; Special Summon this card from your hand, then place counters on this card equal to the number sent to the GY to activate this effect.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per Chain (Quick Effect): You can remove 1 counter from this card, then target 2 face-up cards on the field, including 1 \"B.E.S.\" monster you control; destroy them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "b.e.s." }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
