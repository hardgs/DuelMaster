-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58621589, "Shadow of Eyes", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a monster(s) is Set on your opponent's field: Target 1 of those Set monsters; change that Set monster to face-up Attack Position. (Flip Effects are not activated.)",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
