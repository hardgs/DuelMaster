-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12253117, "World Suppression", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can only activate this card when a Field Spell Card is activated. Negate the Field Spell Card during the turn this card is activated.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
