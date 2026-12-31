-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21076084, "Trickstar Reincarnation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Banish your opponent's entire hand, and if you do, they draw the same number of cards.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "You can banish this card from your GY, then target 1 \"Trickstar\" monster in your GY; Special Summon it.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "trickstar" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
