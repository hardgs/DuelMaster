-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28297833, "Necroface", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "If this card is Normal Summoned: Shuffle all banished cards into the Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "banished", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each card shuffled into the Main Deck by this effect.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "both", where = "deck", filter = {} }, g) end },
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    mandatory = true,
    description = "If this card is banished: Each player banishes 5 cards from the top of their Deck (or their entire Deck, if less than 5).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
