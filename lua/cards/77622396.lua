-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77622396, "Reverse Trap", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Until the End Phase, all effects that add or subtract ATK or DEF are reversed. (Additions now subtract, and subtractions now add, instead. Multiplications and divisions, including halving/doubling, are not affected.)",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
