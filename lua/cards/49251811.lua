-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49251811, "Mystic Probe", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can only activate this card when a Continuous Spell Card is activated. Negate all Continuous Spell Cards during the turn this card is activated.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
