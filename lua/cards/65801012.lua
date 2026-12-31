-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65801012, "Cynet Fusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Fusion Summon 1 Cyberse Fusion Monster from your Extra Deck, using monsters from your hand or field as Fusion Material. If you control no monsters in the Extra Monster Zone, you can also banish up to 1 Cyberse Link Monster from your GY as Fusion Material.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { race = "Cyberse", kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { race = "Cyberse", kind = "monster", isFusion = true, isLink = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
