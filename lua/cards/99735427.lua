-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99735427, "Shadow-Imprisoning Mirror", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Negate all DARK monster effects activated on the field or in the Graveyard.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
