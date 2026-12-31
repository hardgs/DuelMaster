-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48276469, "Chain Burst", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a player activates a Trap Card, they take 1000 damage immediately after it resolves.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
