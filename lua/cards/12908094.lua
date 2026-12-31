-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12908094, "Gagaga Magician - Gagaga Magic", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your hand: You can Special Summon both this card and 1 \"Zubaba\", \"Gagaga\", \"Gogogo\", or \"Dododo\" monster from your hand or GY, except \"Gagaga Magician - Gagaga Magic\", then immediately after this effect resolves, Xyz Summon 1 \"Zubaba\", \"Gagaga\", \"Gogogo\", \"Dododo\", \"Djinn\", \"Heroi",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "zubaba", "gagaga", "gogogo", "dododo" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
