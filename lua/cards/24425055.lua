-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24425055, "Booby Trap E", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Discard 1 card; Set 1 Continuous Trap Card from your hand or Graveyard to your field. That Set card can be activated during this turn.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "hand", filter = { kind = "trap", isContinuous = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
