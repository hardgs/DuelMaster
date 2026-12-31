-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3167573, "Puppet King", function(c)
  c:ignition{
    range = { "hand" },
    description = "When your opponent adds a Monster Card(s) to their hand, except by drawing, you can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If you do, destroy it during your next turn's End Phase.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
