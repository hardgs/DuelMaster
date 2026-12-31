-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69436288, "Doom Kraken", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If \"Umi\" is on the field (Quick Effect): You can target 1 WATER monster you control, except \"Doom Kraken\", and 1 monster your opponent controls; Special Summon this card from your hand, and if you do, return that monster you control to the hand, and if you do that, destroy that opponent's monster.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "doom kraken" }, attribute = "WATER", kind = "monster" } })
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When an opponent's monster declares an attack: You can return this card to the hand, and if you do, negate that attack.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
