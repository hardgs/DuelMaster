-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40551410, "Recette de Personnel (Staff Recipe)", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 Ritual Monster you control; Special Summon 1 \"Nouvelles Token\" (Fiend/DARK/Level 1/ATK 50/DEF 50). This Token's Level becomes the same as that monster's.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isRitual = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Nouvelles", atk = 0, def = 0, level = 1, attribute = "DARK" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send this face-up card from your Spell & Trap Zone to the GY; Ritual Summon 1 \"Nouvelles\" Ritual Monster from your hand by Tributing monsters from your hand or field whose total Levels exactly equal the Level of that Ritual Monster.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = "hand", filter = { names = { "nouvelles" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "field" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
