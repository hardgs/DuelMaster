-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74094021, "Legendary Six Samurai - Mizuho", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control \"Legendary Six Samurai - Shinai\", you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute another face-up \"Six Samurai\" monster, then target 1 card on the field; destroy that target.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "six samurai" }, kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
