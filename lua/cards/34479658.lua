-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34479658, "Dark Alligator", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Summon this card by Tributing 1 Reptile monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Reptile", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    description = "When this card is Tribute Summoned: You can Special Summon \"Alligator Tokens\" (Reptile/DARK/Level 1/ATK 2000/DEF 0), up to the number of Reptile monsters Tributed for this card's Summon.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "alligator tokens" }, race = "Reptile", attribute = "DARK", kind = "monster", level = 1, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this Tribute Summoned card is destroyed by battle, or is destroyed by an opponent's card effect while in its owner's Monster Zone: You can add 1 Reptile monster from your Deck to your hand, except \"Dark Alligator\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Reptile", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
