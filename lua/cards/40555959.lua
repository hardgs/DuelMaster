-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40555959, "Phantom Hand", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "phase_start",
    description = "Once per turn, if you control a face-up \"Infernity\" monster(s), you can remove from play all cards in your hand (face-down) until your next Standby Phase.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
