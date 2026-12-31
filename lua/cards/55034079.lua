-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55034079, "Link Turret", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When this card is activated: Place 4 counters on this card. Each time you take battle damage, place 1 counter on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 4, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    description = "During your Main Phase 2: You can remove 1 counter from this card, then target 1 \"Rokket\" monster in your GY; Special Summon it, but its effects are negated, also it is banished when it leaves the field. You cannot Special Summon monsters from your Extra Deck, except DARK Link Monsters, the turn you",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "rokket" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
