-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98252586, "Follow Wind", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Increase the ATK and DEF of a Winged Beast-Type monster equipped with this card by 300 points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
