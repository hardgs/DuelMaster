-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11961740, "Different Dimension Capsule", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 card from your Deck and remove it from play face-down. During your 2nd Standby Phase after activation, destroy this card and add the removed card to your hand.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
