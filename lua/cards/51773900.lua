-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51773900, "Calming Magic", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card can only be activated at the start of Main Phase 1. During the Main Phases and Battle Phase of this turn, neither player can Summon monsters.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
