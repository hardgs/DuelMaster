-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4259068, "Spell Economics", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You do not pay Life Points to activate Spell Cards.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
