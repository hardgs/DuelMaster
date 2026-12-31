-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63092423, "Linkbelt Wall Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "When you Link Summon: You can Special Summon this card from your hand, and if you do, place 2 counters on it.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 2, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
