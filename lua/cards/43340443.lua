-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43340443, "Forced Back", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Negate the Normal Summon or Flip Summon of a monster and return it to its owner's hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
