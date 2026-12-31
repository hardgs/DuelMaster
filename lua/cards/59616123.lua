-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59616123, "Trap Stun", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Negate all other Trap effects on the field this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
