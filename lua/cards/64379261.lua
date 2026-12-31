-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64379261, "Gorgonic Gargoyle", function(c)
  c:ignition{
    range = { "hand" },
    description = "When you Normal Summon a Rock-Type monster: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
