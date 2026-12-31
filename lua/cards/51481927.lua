-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51481927, "Spell Absorption", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a Spell Card is activated, gain 500 LP immediately after it resolves.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
