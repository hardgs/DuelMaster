-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24285858, "Gladiator's Return", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 3 \"Gladiator Beast\" cards in your Graveyard; shuffle all 3 targets into the Deck, then draw 1 card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "gladiator beast" }, race = "Beast" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
