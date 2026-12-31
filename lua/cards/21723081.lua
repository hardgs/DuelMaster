-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21723081, "XYZ Hyper Cannon", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You must control \"XYZ-Dragon Cannon\", or a Fusion Monster that lists \"XYZ-Dragon Cannon\" as material, to activate this card's effect. This card's effect depends on whose turn it is.\n\u{25cf} Your turn: You can target 1 of your banished Union monsters; place it on the bottom of your Deck, and if you do, dra",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
