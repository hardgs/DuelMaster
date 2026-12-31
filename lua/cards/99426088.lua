-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99426088, "Magikey Maftea", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Fusion Summon 1 \"Magikey\" Fusion Monster from your Extra Deck, using monsters from your hand or field as Fusion Material, OR Ritual Summon 1 \"Magikey\" Ritual Monster from your hand, by Tributing monsters from your hand or field whose total Levels equal or exceed its Level. If you control a Normal Mo",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "magikey" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { kind = "monster", isNormal = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
