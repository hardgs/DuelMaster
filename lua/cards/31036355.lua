-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31036355, "Creature Swap", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each player chooses 1 monster they control and switches control of those monsters with each other. Those monsters cannot change their battle positions for the rest of this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
