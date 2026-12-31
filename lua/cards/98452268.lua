-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98452268, "Odd-Eyes Rebellion Dragon Overlord", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Special Summon this card from your Pendulum Zone, then Special Summon from your Extra Deck, 1 \"Rebellion\" or \"The Phantom Knights\" monster, using this card as material (this is treated as an Xyz Summon), then you can attach 1 card from your Pendulum Zone to it as material.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "2 Level 7 monsters\nYou can also Xyz Summon this card by using a \"Rebellion\" Xyz Monster you control as material.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "xyz", sel = { t = "search", who = "me", where = "extra", filter = { names = { "rebellion" }, kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "(Transfer its materials to this card.) If you can Pendulum Summon Level 7, you can Pendulum Summon this face-up card from your Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "pendulumSummon" })
      kit.op(g, { op = "pendulumSummon" })
    end,
  }
end)
