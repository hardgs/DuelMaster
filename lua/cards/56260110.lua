-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56260110, "Raimei", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Decrease your opponent's Life Points by 300 points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
