-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83008724, "Gunkan Suship Catch-of-the-Day", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can reveal 1 \"Gunkan Suship Shari\" in your hand; place 1 counter on this card, and if you do, reveal 1 \"Gunkan\" Xyz Monster from your Extra Deck, and your opponent declares 1 \"Gunkan\" monster's card name, except \"Gunkan Suship Shari\", that is mentioned on any \"Gunkan\" Xyz Monster,",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
