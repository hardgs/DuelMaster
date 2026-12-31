-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54320860, "Infernity Patriarch", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While you have no cards in your hand, if an \"Infernity\" monster(s) you control would be destroyed by battle or card effect, you can banish this card from your GY instead.",
    condition = function(g) return #g:hand(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
