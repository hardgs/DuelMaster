-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25687946, "Melffy Footsteps", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add up to 4 \"Melffy\" monsters with different names from your Deck to your hand, then it becomes the End Phase of this turn.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "melffy" }, kind = "monster" }, n = { min = 1, max = 4 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, then target 2 \"Melffy\" cards in your GY, except \"Melffy Footsteps\"; add 1 of them to your hand, and if you do, place the other on the bottom of your Deck. You cannot Special Summon the turn you activate this card, except \"Melffy\" monsters.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "melffy", "melffy footsteps" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
end)
