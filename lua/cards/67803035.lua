-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67803035, "Reincarnation of the Unchained", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 \"Abomination's Prison\", or 1 \"Unchained\" Spell, except \"Reincarnation of the Unchained\", from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "abomination's prison", "unchained", "reincarnation of the unchained" }, kind = "spell", exclude = "reincarnation of the unchained" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target up to 3 \"Unchained\" cards in your GY, except \"Reincarnation of the Unchained\"; shuffle them into the Deck, then you can destroy other cards you control up to the number shuffled.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "grave", who = "me", filter = { names = { "unchained", "reincarnation of the unchained" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
