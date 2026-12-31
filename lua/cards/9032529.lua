-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9032529, "Graceful Tear", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Add 1 card from your hand to your opponent's hand, then gain 2000 LP.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
