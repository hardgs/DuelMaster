-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71768839, "I.A.S. -Invasive Alien Species-", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle or card effects while your opponent has a face-up card in their Field Zone.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "If your opponent has a face-up card in their Field Zone: You can target 1 monster they control; destroy it, and if you do, this card gains 1000 ATK.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If your opponent has a face-up card in their Field Zone, while this card is in your GY: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
