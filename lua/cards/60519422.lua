-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60519422, "Kishido Spirit", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Monsters on your side of the field cannot be destroyed in a battle if the monsters' ATK are equal.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
