-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67359907, "Disaster, Dragon Ruler of All Apocalypses", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Xyz Summoned: You can target up to 4 Level 7 \"Dragon Ruler\" monsters in your GY and/or banishment; attach them to this card, then you can banish all monsters from your opponent's field and GY with a same Attribute as this card's materials.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 4 }, where = { "grave", "banished" }, who = "me", filter = { names = { "dragon ruler" }, race = "Dragon", kind = "monster", level = 7 } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While this card has LIGHT, DARK, EARTH, WATER, FIRE, and WIND \"Dragon Ruler\" monsters as material, it gains 4600 ATK/DEF, also it is unaffected by other cards' effects.",
    stat = { atk = 4600, def = 4600 },
  }
end)
