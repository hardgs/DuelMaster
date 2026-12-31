-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5059914, "Amazoness Dramatic Rescue", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control an \"Amazoness\" monster or \"Harpie Lady\", you can activate this card the turn it was Set. Target 1 monster on the field; Special Summon 1 \"Harpie\" or \"Amazoness\" monster from your hand or Deck, and if you do, return the targeted monster to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "harpie", "amazoness" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; add 1 \"Harpie\" or \"Amazoness\" monster from your GY or banishment to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
