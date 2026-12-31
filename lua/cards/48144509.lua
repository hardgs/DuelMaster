-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48144509, "Odd-Eyes Fusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Fusion Summon 1 Dragon Fusion Monster from your Extra Deck, using monsters from your hand or field as Fusion Materials. If your opponent controls 2 or more monsters and you control no monsters, you can also use up to 2 \"Odd-Eyes\" monsters in your Extra Deck as Fusion Materials.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { race = "Dragon", kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
