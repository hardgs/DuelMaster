-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22371016, "Ally of Justice Unknown Crusher", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    mandatory = true,
    description = "When this card battles a LIGHT monster, remove that monster from play after damage calculation.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
