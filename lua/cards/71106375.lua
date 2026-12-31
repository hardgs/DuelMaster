-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71106375, "Jurrac Iguanon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card destroys an opponent's monster by battle, you can select 1 Set card your opponent controls, and return it to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
