-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42598242, "Special Hurricane", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 1 card from your hand. Destroy all Special Summoned monsters on the field.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
