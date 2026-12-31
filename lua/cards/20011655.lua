-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20011655, "Beast of Talwar - The Sword Summit", function(c)
  c:ignition{
    range = { "hand" },
    description = "(This card is always treated as an \"Archfiend\" card.)\nIf you control no monsters, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
