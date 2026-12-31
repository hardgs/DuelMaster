-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63465535, "Underground Arachnid", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card would be destroyed by battle, you can destroy the monster equipped to this card by its effect instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
