-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20065549, "Non-Spellcasting Area", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "All face-up monsters, except for Effect Monsters, are unaffected by other Spell effects.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
