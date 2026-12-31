-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93087299, "Swords of Burning Light", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While you control no monsters, monsters your opponent controls cannot declare attacks. If you control a monster, or if your opponent has 5 or more cards in their hand, destroy this card.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
