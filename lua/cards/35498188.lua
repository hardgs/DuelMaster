-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35498188, "Action Magic - Double Banking", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Discard 1 card; this turn, if a monster you currently control destroys an opponent's monster by battle, it can make a second attack in a row.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    description = "During your Main Phase, if this card is in your GY, except the turn this card was sent to the GY: You can discard 1 Spell; Set this card.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
