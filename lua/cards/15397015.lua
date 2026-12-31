-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15397015, "Inspector Boarder", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be Normal or Special Summoned if you control a monster. Neither player can activate monster effects unless the number of monster effects that player has previously activated that turn is less than the number of monster card types currently on the field (Ritual, Fusion, Synchro, Xyz, Pendulum,",
    operation = function(g)
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
end)
