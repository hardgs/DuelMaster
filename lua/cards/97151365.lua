-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97151365, "Spacegate", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a monster your opponent controls attacks or is attacked, place 1 Gate Counter on this card at the end of the Damage Step.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Gate", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    description = "During your Main Phase: You can send this card to the Graveyard; Special Summon 1 monster from your hand whose Level is less than or equal to the number of Gate Counters on this card.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
