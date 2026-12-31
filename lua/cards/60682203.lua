-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60682203, "Cold Wave", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card can only be activated at the start of Main Phase 1. Until your next turn, you and your opponent cannot play or Set any Spell or Trap Cards.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
