-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8814959, "Evilswarm Mandragora", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls more monsters than you do, you can Special Summon this card (from your hand).",
    condition = function(g) return #g:monsters(g.opponent) > #g:monsters(g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
