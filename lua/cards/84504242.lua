-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84504242, "Megalith Portal", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "The first time each Ritual Summoned monster would be destroyed by battle each turn, it is not destroyed. If a \"Megalith\" monster is Special Summoned (except during the Damage Step): You can target 1 Ritual Monster in your GY; add it to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster", isRitual = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
