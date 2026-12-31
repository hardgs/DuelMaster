-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50071178, "King of Yamimado", function(c)
  c:ignition{
    range = { "hand" },
    description = "If this card is in your hand, and \"Yami\" and/or 2 or more face-down cards are on the field: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "When a monster on the field with less ATK than this card activates its effect or declares an attack (Quick Effect): You can destroy that monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
