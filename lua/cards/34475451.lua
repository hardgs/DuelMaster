-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34475451, "Construction Train Signal Red", function(c)
  c:trigger{
    range = { "hand" },
    speed = 1,
    event = "attack_declared",
    description = "When an opponent's monster declares an attack: You can Special Summon this card from your hand, and if you do, change the attack target to this card and proceed to damage calculation.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
