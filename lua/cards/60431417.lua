-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60431417, "Twilight Twin Dragons", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control \"Punishment Dragon\": Target 1 \"Judgment Dragon\" in your GY; add it to your hand, then send the top 4 cards of your Deck to the GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "judgment dragon" }, race = "Dragon" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "mill", who = "me", n = 4 })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this card is sent from the Deck to the GY by a \"Lightsworn\" monster's effect: You can target 1 \"Punishment Dragon\" in your GY; add it to your hand, then banish the top 4 cards of your Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "punishment dragon" }, race = "Dragon" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
