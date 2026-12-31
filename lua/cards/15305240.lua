-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15305240, "Creature Seizure", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each player gives their opponent control of 1 of their monsters (controller's choice). You must choose a face-up Normal Monster.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
