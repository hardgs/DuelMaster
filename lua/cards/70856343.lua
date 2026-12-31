-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70856343, "Radiant Vouirescence", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned while your opponent controls a monster: You can discard 1 card; send any number of \"Radiant Vouirescence\" from your Deck to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "radiant vouirescence" } }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
