-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6901008, "Phantom King Hydride", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If you use this card you control for a Synchro Summon, you can treat it as a non-Tuner monster.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
