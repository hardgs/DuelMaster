-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49785720, "Brotherhood of the Fire Fist - Coyote", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a \"Fire Formation\" Spell/Trap Card, and no monsters, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
