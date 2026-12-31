-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27315304, "Mist Wurm", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    mandatory = true,
    description = "If this card is Synchro Summoned: Target up to 3 cards your opponent controls; return those targets to the hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
