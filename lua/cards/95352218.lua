-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95352218, "Unification", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Once per turn, during each player's Standby Phase: The turn player declares a Level from among the face-up monsters they control, then sends all face-up monsters they control with a different Level to the Graveyard.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
