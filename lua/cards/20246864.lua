-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20246864, "Windwitch - Freeze Bell", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If all monsters you control are \"Windwitch\" monsters (min. 1): You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can increase this card's Level by 1.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "A WIND Synchro Monster that was Summoned using this card as Synchro Material cannot be destroyed by battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ attribute = "WIND", kind = "monster", isSynchro = true }, t, g) end,
  }
end)
