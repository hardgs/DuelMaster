-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67443336, "Balance of Judgment", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "activated",
    description = "If your opponent controls more cards than the combined number of cards in your hand and that you control: Draw cards equal to their surplus. You can only activate 1 \"Balance of Judgment\" per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
