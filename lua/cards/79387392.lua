-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79387392, "Reactor Slime", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can activate this effect; Special Summon 2 \"Slime Tokens\" (Aqua/WATER/Level 1/ATK 500/DEF 500), also you cannot Normal or Special Summon monsters for the rest of this turn, except Divine-Beast monsters.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Slime Tokens", atk = 0, def = 0, level = 1, attribute = "WATER" })
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Battle Phase (Quick Effect): You can Tribute this card; Set 1 \"Metal Reflect Slime\" from your hand, Deck, or GY.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "hand", filter = { names = { "metal reflect slime" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
