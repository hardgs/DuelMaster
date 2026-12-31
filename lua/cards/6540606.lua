-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6540606, "Spiritual Water Art - Aoi", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 WATER monster; look at your opponent's hand, then send 1 card from their hand to the Graveyard.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "WATER", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
