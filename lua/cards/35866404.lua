-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35866404, "Grandram", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls a face-up Xyz Monster, you can Special Summon this card (from your hand) in face-up Attack Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
