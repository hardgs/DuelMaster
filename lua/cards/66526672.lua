-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66526672, "Labyrinth of Nightmare", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Once per turn, during each player's End Phase: Change the battle positions of all face-up monsters the turn player controls.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
