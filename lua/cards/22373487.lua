-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22373487, "Get Out!", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 2 monsters your opponent controls that were Special Summoned from the Extra Deck; shuffle them into the Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "extra", "deck" }, who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
