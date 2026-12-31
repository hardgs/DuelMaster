-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25274141, "Urgent Schedule", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls more monsters than you do: Special Summon 1 Level 4 or lower and 1 Level 5 or higher EARTH Machine monsters from your Deck in Defense Position, but negate their effects. You cannot declare attacks the turn you activate this card, except with Machine monsters.",
    condition = function(g) return #g:monsters(g.opponent) > #g:monsters(g.player) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Machine", attribute = "EARTH", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Set card is sent from the field to the GY: You can add 1 Level 10 Machine monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Machine", kind = "monster", level = 10 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
