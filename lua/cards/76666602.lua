-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76666602, "The Dragon that Devours the Dogma", function(c)
  c:continuous{
    range = { "monster" },
    description = "While an \"Ecclesia\" monster is on the field or in either GY, this card gains 500 ATK, also it is unaffected by other cards' effects.",
    stat = { atk = 500 },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can shuffle up to 2 cards from any GY(s) and/or banishment into the Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = { "grave", "banished" }, filter = {}, n = { min = 1, max = 2 } }, pos = "shuffle" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "During the End Phase, if this card is in the GY because it was sent there this turn: You can add 1 \"Dogmatika\" or \"Tri-Brigade\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dogmatika", "tri-brigade" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
