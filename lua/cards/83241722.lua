-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83241722, "Dice Re-Roll", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "One time, during the rest of this turn, if either player(s) rolls a die (or dice), you can have the player(s) re-roll. (You can only gain this effect once per turn.)",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
