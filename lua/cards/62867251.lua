-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62867251, "Light of Intervention", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "While this card is on the field, Monster Cards cannot be Set or flipped face-down. If a Monster Card would be Set, it must be Normal Summoned in face-up Defense Position.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
