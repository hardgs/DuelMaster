-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54109233, "Infinite Dismissal", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Level 3 or lower monsters are destroyed during the End Phase of the turn that they are Normal Summoned or Flip Summoned.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
