-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12181376, "Triangle Ecstasy Spark", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Until the end of this turn, the ATK of all \"Harpie Lady Sisters\" currently on the field becomes 2700, your opponent cannot activate any Trap Cards, also negate all your opponent's Trap effects on the field.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
