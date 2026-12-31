-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25345186, "After the Struggle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card can only be activated during Main Phase 1. All monsters on both sides of the field that have been involved in damage calculation are destroyed during the End Step of the turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
