-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37115973, "Numeral Hunter", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Summoned: Return all \"Number\" Xyz Monsters on the field to the Extra Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "number" }, kind = "monster", isXyz = true }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle with an Xyz Monster.",
    props = { "indestructible_battle" },
  }
  c:continuous{
    range = { "monster" },
    description = "This card is unaffected by the effects of Xyz Monsters.",
    props = { "indestructible_effect" },
  }
end)
