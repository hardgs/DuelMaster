-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68170903, "A Feint Plan", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "A player cannot attack face-down monsters during this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
