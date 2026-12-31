-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37742478, "Honest", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can return this face-up card from the field to the hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field", "hand" },
    speed = 1,
    event = "damage_step",
    description = "During the Damage Step, when a LIGHT monster you control battles (Quick Effect): You can send this card from your hand to the GY; that monster gains ATK equal to the ATK of the opponent's monster it is battling, until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "statPer", sel = { t = "event", n = { min = 1, max = 99, all = true } }, source = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" } }, key = "atk", dur = "end_turn" })
    end,
  }
end)
