-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10474647, "Depresspard", function(c)
  c:ignition{
    range = { "hand" },
    description = "If this is the only card in your hand: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    mandatory = true,
    description = "If this card battles an opponent's monster, you take any battle damage your opponent would have taken from that battle.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
