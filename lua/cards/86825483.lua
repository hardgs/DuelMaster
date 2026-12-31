-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86825483, "Constellar Belt", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "The activation of LIGHT monsters' effects cannot be negated.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
