-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7236721, "Scareclaw Defanging", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your opponent cannot target \"Scareclaw\" Link Monsters or \"Visas Starfrost\" you control with card effects, also they cannot be destroyed by your opponent's card effects. Banish any monster destroyed by battle with a \"Scareclaw\" Link Monster or \"Visas Starfrost\" you control. You can banish 1 \"Scarecla",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "opponent", filter = { names = { "scareclaw", "visas starfrost" }, kind = "monster", isLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
