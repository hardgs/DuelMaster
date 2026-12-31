-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83629030, "Toon Cyber Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls a monster and you control no monsters, you can Special Summon this card (from your hand).",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While you control \"Toon World\" and your opponent controls no Toon monsters, this card can attack your opponent directly.",
    props = { "direct_attack" },
  }
end)
