-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58641905, "Ring of Defense", function(c)
  c:quick{
    range = { "hand", "set" },
    speed = 3,
    description = "When a Trap effect that inflicts damage is activated: Make that effect damage 0.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
