-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39041550, "Beetrooper Scale Bomber", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If an Insect monster(s) is Normal or Special Summoned to your field (except during the Damage Step): You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a monster your opponent controls activates its effect (Quick Effect): You can Tribute 1 Insect monster; destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Insect", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
