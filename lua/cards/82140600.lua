-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82140600, "Avalon", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 5 \"Noble Knight\" monsters in your Graveyard, including at least 1 \"Artorigus\" monster and at least 1 \"Laundsallyn\" monster; banish those targets, and if you do, destroy all cards on the field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "noble knight", "artorigus", "laundsallyn" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
