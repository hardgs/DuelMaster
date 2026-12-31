-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70711847, "Danger! Nessie!", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal this card in your hand; your opponent randomly chooses 1 card from your entire hand, then you discard the chosen card.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "discardRandom", who = "me", random = true, n = 1 })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Nessie!\" from your hand, and if you do, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is discarded: You can add 1 \"Danger!\" card from your Deck to your hand, except \"Danger!",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "danger!" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
