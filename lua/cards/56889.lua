-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56889, "Cross-Dimensional Duel", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Target 1 \"Ancient Gear\" monster you control; banish it. During the next Standby Phase, return that banished monster to the field, and if you do, its ATK becomes double its original ATK until the end of that turn. If 1 or more \"Ancient Gear Golem\" or \"Ancient Gear Golem - Ultimate Pound\" you control ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "ancient gear" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "end_turn" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
