-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52648457, "Gorgon's Eye", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Until the end of this turn, all effects of Defense Position monsters are negated.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
