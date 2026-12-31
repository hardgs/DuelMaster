-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11489642, "Triangle O", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If you control \"Crystal Skull\", \"Ashoka Pillar\", and \"Cabrera Stone\": Destroy all cards on the field, also for the rest of this turn, your opponent takes any effect damage you would have taken instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card from your GY, then target 1 each of \"Crystal Skull\", \"Ashoka Pillar\", and \"Cabrera Stone\" in your GY; shuffle them into the Deck, then draw 3 cards.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "grave", who = "me", filter = { names = { "crystal skull", "ashoka pillar", "cabrera stone" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 3, who = "me" })
    end,
  }
end)
