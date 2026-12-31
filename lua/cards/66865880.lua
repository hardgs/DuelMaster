-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66865880, "Marshmallon Glasses", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While \"Marshmallon\" is in your Monster Zone, your opponent cannot target monsters other than \"Marshmallon\" for attacks.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
