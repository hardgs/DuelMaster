-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69724380, "Terrible Deal", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only by paying 1000 Life Points when your opponent activates a Spell Card. Your opponent discards 1 random card.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
