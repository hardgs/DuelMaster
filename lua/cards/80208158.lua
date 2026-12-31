-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80208158, "D.D. Esper Star Sparrow", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "attack_declared",
    description = "When an opponent's monster declares a direct attack while this card is in your Graveyard: You can Special Summon this card from your Graveyard in face-up Defense Position.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
