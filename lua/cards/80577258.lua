-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80577258, "The Weather Snowy Canvas", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "\"The Weather\" Effect Monsters in your Main Monster Zones of this card's column and its adjacent columns gain this effect.\n\u{25cf} You can banish this card (Quick Effect); add 1 \"The Weather\" card from your Deck to your hand, also you cannot add cards from your Deck to your hand for the rest of this turn, ",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "the weather" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
