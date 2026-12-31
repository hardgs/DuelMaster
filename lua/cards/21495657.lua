-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21495657, "Zefraxi, Treasure of the Yang Zing", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "pendulum_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Pendulum Summoned, or Special Summoned from the Main Deck: You can target 1 \"Yang Zing\" or \"Zefra\" monster you control, except \"Zefraxi, Treasure of the Yang Zing\"; that face-up monster is treated as a Tuner this turn, also place this card on the bottom of the Deck when it leaves the",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "yang zing", "zefra", "zefraxi, treasure of the yang zing" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
