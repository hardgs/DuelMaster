-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71650854, "Magical Mid-Breaker Field", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate this card at the start of your Main Phase 1 or 2. During each player's Main Phase 1, monsters on the field cannot be destroyed by their opponent's card effects, also neither player can target monsters their opponent controls. You cannot activate or Set Field Spell Cards.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
