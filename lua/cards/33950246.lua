-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33950246, "Royal Command", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Flip monsters' effects cannot be activated, also their effects are negated.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
