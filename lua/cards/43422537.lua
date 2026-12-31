-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43422537, "Double Summon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can conduct 2 Normal Summons/Sets this turn, not just 1.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
