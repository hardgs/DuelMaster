-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95664204, "Zexal Catapult", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"ZW -\" or \"ZS -\" monster from your hand, then, if you control a \"Utopia\" monster, you can make all monsters you currently control become all Level 4 or all Level 5.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "zw -", "zs -" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, except the turn this card was sent to the GY: You can banish 1 \"ZW -\" or \"ZS -\" monster and this card from your GY, then target 1 card your opponent controls; destroy it.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "zw -", "zs -" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
