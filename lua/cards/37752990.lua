-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37752990, "Dinomist Ceratops", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "If another \"Dinomist\" card(s) you control would be destroyed by battle or an opponent's card effect, you can destroy this card instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "If all monsters you control are \"Dinomist\" monsters (min. 1), and none are \"Dinomist Ceratops\", you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
