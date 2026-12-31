-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19605133, "Naturia Ladybug", function(c)
  c:ignition{
    range = { "grave" },
    description = "When you Synchro Summon a \"Naturia\" Synchro Monster, you can Special Summon this card from your Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase, you can Tribute this card to select 1 face-up \"Naturia\" monster you control.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "It gains 1000 ATK until the End Phase.",
    stat = { atk = 1000 },
  }
end)
