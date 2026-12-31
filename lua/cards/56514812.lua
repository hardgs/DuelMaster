-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56514812, "Kunoichi", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When control of this face-up card changes, its new controller discards 1 random card.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
