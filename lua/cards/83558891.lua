-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83558891, "Scareclaw Arrival", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Scareclaw\" monster or \"Visas Starfrost\" in your GY; Special Summon it in Defense Position. If a \"Scareclaw\" Link Monster(s) you control would be destroyed by battle or card effect, you can banish this card from your GY instead.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "scareclaw", "visas starfrost" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
