-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83544697, "Contact with Gusto", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 2 \"Gusto\" monsters in your Graveyard and 1 card your opponent controls; shuffle both targets in your Graveyard into the Deck, then destroy the opponent's target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { names = { "gusto" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
