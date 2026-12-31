-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4333086, "Shiranui Style Swallow's Slash", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 Zombie-Type monster, then target 2 cards on the field; destroy them, then banish 1 \"Shiranui\" monster from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Zombie", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "shiranui" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
