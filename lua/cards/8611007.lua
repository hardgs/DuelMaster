-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8611007, "Lavalval Dragun", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can add 1 \"Laval\" monster from your Deck to your hand, then send 1 \"Laval\" monster from your hand to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "laval" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "laval" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
