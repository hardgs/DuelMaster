-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29882827, "Ryu-Ge Rising", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Add 1 \"Ryu-Ge\" monster from your Deck to your hand, then you can add 1 \"Ryu-Ge\" Pendulum Monster from your hand to your face-up Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ryu-ge" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During your Main Phase, if you control a \"Ryu-Ge\" Pendulum Monster Card: You can banish this card and 1 \"Ryu-Ge\" monster from your GY; Special Summon 1 \"Ryu-Ge\" monster with the same original Type as that banished monster from your Deck.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "banished" }, filter = { names = { "ryu-ge" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
