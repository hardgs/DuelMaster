-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91500017, "Toon Bookmark", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Toon World\", or 1 card that specifically lists the card \"Toon World\" in its text, from your Deck to your hand, except \"Toon Bookmark\". If a \"Toon World(s)\" you control would be destroyed by card effect, you can banish this card from your GY instead.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "toon world" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
