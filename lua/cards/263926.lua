-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(263926, "Bonze Alone", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) in Attack Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If another monster(s) is Summoned to your field while you control this monster: Destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
