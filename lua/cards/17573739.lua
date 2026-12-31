-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17573739, "Alector, Sovereign of Birds", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls 2 or more face-up monsters of the same Attribute, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 face-up card on the field; that target's effects are negated during this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
