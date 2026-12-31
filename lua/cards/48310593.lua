-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48310593, "Finite Cards", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "The hand size limit of each player becomes 3.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
