-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36982581, "Gishki Nekromirror", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card can be used to Ritual Summon any \"Gishki\" Ritual Monster. You must also Tribute monsters from your hand or field, whose total Levels exactly equal the Level of the Ritual Monster you Ritual Summon, OR Tribute 1 face-up monster your opponent controls. If you Ritual Summon using this card, y",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = "hand", filter = { names = { "gishki" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this card is in your GY: You can target 1 \"Gishki\" monster in your GY; place that card on top of the Deck, and if you do, place this card on the bottom of the Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "gishki" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
