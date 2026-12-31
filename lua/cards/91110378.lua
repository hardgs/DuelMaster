-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91110378, "Star Seraph Sovereignty", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you Normal or Special Summon a \"Star Seraph\" monster(s), except during the Damage Step: You can Special Summon this card from your hand, and if you do, draw 1 card, then you can Special Summon it if it is a \"Star Seraph\" monster.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
