-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87112784, "Banishment of the Darklords", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Darklord\" card from your Deck to your hand, except \"Banishment of the Darklords\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "darklord" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
