-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3084730, "Bio-Insect Armor", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your hand or GY and you do not control \"Bio-Insect Armor\": You can target 1 Insect monster you control; equip this card to it, but banish it when it leaves the field, also banish this Equip Card when it leaves the field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Insect", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "The equipped monster gains 1500 ATK/2000 DEF during the Battle Phase and Main Phase 2, only.",
    stat = { atk = 1500, def = 2000 },
  }
end)
