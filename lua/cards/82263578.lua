-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82263578, "After the Storm", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If there are no other cards on the field: Target 1 WATER or WIND monster in your Graveyard; add that target to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { attribute = "WATER", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
