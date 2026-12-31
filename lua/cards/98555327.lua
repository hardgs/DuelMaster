-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98555327, "Galaxy Wizard", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can increase this card's Level by 4 until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 4, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card; add 1 \"Galaxy\" card from your Deck to your hand, except \"Galaxy Wizard\".",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "galaxy" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
