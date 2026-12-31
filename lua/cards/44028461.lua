-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44028461, "Blackback", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "During your turn: Target 1 \"Blackwing\" monster with 2000 or less ATK in your Graveyard; Special Summon that target. You cannot Normal Summon/Set during the turn you activate this card.",
    condition = function(g) return g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "blackwing" }, kind = "monster", atkMax = 2000 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
