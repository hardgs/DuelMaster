-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24707869, "Bright Future", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 2 of your banished Psychic-Type monsters; return both those targets to the Graveyard and draw 1 card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { race = "Psychic", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
