-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31245780, "Battle Mania", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only during your opponent's Standby Phase. All face-up monsters your opponent controls are changed to Attack Position, and cannot change their battle positions this turn. All monsters your opponent currently controls must attack this turn, if able.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
