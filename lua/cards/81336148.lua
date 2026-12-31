-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81336148, "Sword Master", function(c)
  c:ignition{
    range = { "hand" },
    description = "If a Warrior-Type monster you control attacks your opponent's monster, and the opponent's monster is not destroyed by battle, at the end of the Damage Step you can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
