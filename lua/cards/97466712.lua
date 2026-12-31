-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97466712, "Hack Worm", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls no monsters, you can Special Summon this card (from your hand).",
    condition = function(g) return #g:monsters(g.opponent) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
