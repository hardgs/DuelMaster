-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72413000, "Fluffal Wings", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your Graveyard and you control \"Toy Vendor\": You can banish this card from your Graveyard, then target 1 \"Fluffal\" monster in your Graveyard; banish it, and if you do, draw 1 card, then you can send 1 \"Toy Vendor\" you control to the Graveyard, and if you do, draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "fluffal" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = { names = { "toy vendor" } }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
