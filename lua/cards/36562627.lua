-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36562627, "Second Coin Toss", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "activated",
    description = "When a coin toss is performed, you can choose to redo the coin toss. (If the toss involved multiple coin flips, redo all of them.) You can only use the effect of \"Second Coin Toss\" once per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
