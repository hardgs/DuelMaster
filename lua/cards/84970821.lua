-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84970821, "Curse of Darkness", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a Spell Card is activated, immediately after it resolves, the player that activated it takes 1000 damage.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
