-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24668830, "Germ Infection", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "The ATK of a non Machine-Type monster equipped with this card is decreased by 300 points at each of its Standby Phases.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
