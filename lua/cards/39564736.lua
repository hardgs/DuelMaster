-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39564736, "Fullmetalfoes Fusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Fusion Summon 1 \"Metalfoes\" Fusion Monster from your Extra Deck, using monsters from your hand or field as Fusion Materials.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "metalfoes" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
