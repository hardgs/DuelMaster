-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98437424, "Naturia Cosmobeet", function(c)
  c:trigger{
    range = { "monster", "spell", "field", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When your opponent Normal Summons or Sets a monster, you can Special Summon this card from your hand.",
    condition = function(g) return (g.event.player ~= g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
