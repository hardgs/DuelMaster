-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31557782, "Ancient Gear", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control an \"Ancient Gear\", you can Special Summon this card (from your hand) in face-up Attack Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
