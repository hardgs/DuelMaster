-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57139487, "Chain Disappearance", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a monster(s) with 1000 or less ATK is Summoned: Banish that monster(s) with 1000 or less ATK, then your opponent banishes all cards with the same name as that card(s) from their hand and Deck.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
