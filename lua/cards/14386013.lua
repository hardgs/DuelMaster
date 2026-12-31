-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14386013, "Dark Spirit's Mastery", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Discard 1 card; add 1 \"Destiny Board\" or 1 Level 8 Fiend monster from your Deck or GY to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "destiny board" }, race = "Fiend", kind = "monster", level = 8 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, except the turn this card was sent to the GY; place any number of \"Destiny Board\" and/or \"Spirit Message\" cards with different names from your hand or GY on the bottom of the Deck in any order, then draw the same number of cards.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "grave", filter = { names = { "destiny board", "spirit message" } }, n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
