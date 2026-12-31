-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99910751, "Mokey Mokey Adrift", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can discard this card; add 1 \"Mokey Mokey\" card from your Deck to your hand, except \"Mokey Mokey Adrift\".",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mokey mokey" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
