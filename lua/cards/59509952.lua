-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59509952, "Archlord Kristya", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "If you have exactly 4 Fairy monsters in your GY, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
