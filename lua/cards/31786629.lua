-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31786629, "Thunder Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can discard this card; add up to 2 \"Thunder Dragon\" from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "thunder dragon" }, race = "Dragon" }, n = { min = 1, max = 2 } }, reveal = true })
    end,
  }
end)
