-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83308376, "Swordsoul Punishment", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a Synchro Monster: Target 1 card on the field or in either GY; banish it. If your opponent controls a Ritual, Fusion, Synchro, Xyz, or Link Monster: You can banish 1 Synchro Monster from your GY; add this card from the GY to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
