-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56119752, "Present Card", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Your opponent discards their entire hand, then draws 5 cards. You can only activate 1 \"Present Card\" per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
