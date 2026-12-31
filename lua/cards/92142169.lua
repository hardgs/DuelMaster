-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92142169, "Bite Bug", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls a face-up Xyz Monster, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When you do: Target 1 monster your opponent controls; that monster loses 300 ATK.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = -300, dur = "end_turn" })
    end,
  }
end)
