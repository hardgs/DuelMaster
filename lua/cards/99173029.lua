-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99173029, "Spiritual Energy Settle Machine", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "As long as this card remains face-up on the field, all Spirit monsters remain face-up on the field and do not return to their owners' hands during the End Phase even if they are Normal Summoned or flipped face-up. Discard 1 card from your hand during each of your End Phases. If you do not, destroy t",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
