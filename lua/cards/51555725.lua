-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51555725, "Scrap Breaker", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls a monster, you can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "When this card is Special Summoned this way, select 1 face-up \"Scrap\" monster you control, and destroy it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
