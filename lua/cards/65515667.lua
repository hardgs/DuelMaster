-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65515667, "Motor Kaiser", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal this card in your hand; immediately after this effect resolves, Normal Summon 1 DARK Machine monster.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 monster you control; destroy it, then you can Special Summon 1 \"Engine Token\" (Machine/EARTH/Level 1/ATK 200/DEF 200) in Attack Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "token", count = 1, name = "Engine", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
end)
