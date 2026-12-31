-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52097679, "Shield & Sword", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Switch the original ATK and DEF of all face-up monsters currently on the field, until the end of this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
