-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95403418, "Starduston", function(c)
  c:ignition{
    range = { "monster" },
    description = "If you control more monsters than your opponent does, destroy this card.",
    condition = function(g) return #g:monsters(g.player) > #g:monsters(g.opponent) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
