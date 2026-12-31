-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23471572, "Solomon's Lawbook", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Skip your next Standby Phase.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
