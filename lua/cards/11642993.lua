-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11642993, "S-Force World Sorting", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If an \"S-Force\" monster you control would banish a card(s) from your hand to activate its effect, you can send 1 \"S-Force\" card from your Deck to the GY instead, except \"S-Force World Sorting\". If another card(s) is banished (except during the Damage Step): You can target 1 card in your opponent's f",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "s-force" } } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
