-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63198739, "Primite Dragon Ether Beryl", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "If this card is Normal Summoned: You can Set 1 \"Primite\" Spell/Trap from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "primite" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card; send 1 Normal Monster from your Deck to the GY.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { kind = "monster", isNormal = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "During your Standby Phase, if you have a Normal Monster in your field or GY: You can add this card from the GY to your hand.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
