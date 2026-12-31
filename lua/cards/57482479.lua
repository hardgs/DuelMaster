-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57482479, "Luminous Soldier", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    mandatory = true,
    description = "If this card battles a DARK monster, increase the ATK of this card by 500 points during the Damage Step only.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
