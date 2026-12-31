-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18378992, "Malefic Selector", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish 2 \"Malefic\" cards from your GY; add 2 \"Malefic\" cards from your Deck to your hand, except \"Malefic Selector\", with different names from each other and from the banished cards.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 2, filter = { names = { "malefic" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "malefic" } }, n = { min = 2, max = 2 } }, reveal = true })
    end,
  }
end)
