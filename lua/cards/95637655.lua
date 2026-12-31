-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95637655, "Backup Warrior", function(c)
  c:ignition{
    range = { "monster" },
    description = "You cannot Synchro Summon the turn you Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
