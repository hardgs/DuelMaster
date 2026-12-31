-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26120084, "Super Double Summon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "During the End Phase of this turn, return it to your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
