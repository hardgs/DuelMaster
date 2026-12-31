-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45148985, "Metaphys Executor", function(c)
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if your opponent controls more cards than you do: You can target 1 of your banished \"Metaphys\" monsters; Special Summon it, but banish it during the End Phase of the next turn.",
    condition = function(g) return (#g:monsters(g.opponent) + #g:spellTraps(g.opponent)) > (#g:monsters(g.player) + #g:spellTraps(g.player)) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { names = { "metaphys" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
