-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29905795, "The Fabled Chawa", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    description = "During your Main Phase: You can activate this effect; discard 1 \"Fabled\" monster, and if you do, Special Summon this card from your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
