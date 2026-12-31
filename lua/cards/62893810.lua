-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62893810, "Dicelops", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn: You can roll a six-sided die, then apply the result.\n\u{25cf} 1: Look at your opponent's hand, also discard 1 card from their hand.\n\u{25cf} 2, 3, 4, 5: Discard 1 card.\n\u{25cf} 6: Discard your entire hand.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
