-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27541267, "Infestation Pandemic", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "All face-up \"lswarm\" monsters you currently control are unaffected by other Spell/Trap effects this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
