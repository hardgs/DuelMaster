-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94163677, "Infinite Cards", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "There is no limit to the number of cards in players' hands.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
