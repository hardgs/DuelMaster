-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60187739, "Turbo Booster", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you have Normal Summoned a monster this turn, you can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card to destroy 1 monster your opponent controls that battled one of your monsters this turn.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
