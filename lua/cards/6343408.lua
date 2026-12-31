-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6343408, "Miracle Dig", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "activated",
    description = "If 5 or more of your monsters are currently removed from play, return 3 of them to the Graveyard.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
