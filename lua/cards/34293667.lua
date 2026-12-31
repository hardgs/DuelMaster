-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34293667, "Ice Barrier", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; send 1 Level 5 or higher WATER monster from your Deck to the GY, then, you can add 1 WATER monster from your GY to your hand, also, until the end of your next turn after this effect resolves, you cannot Special Summon monsters, except WATER monsters.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { attribute = "WATER", kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { attribute = "WATER", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
