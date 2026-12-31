-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94666032, "Revendread Origin", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "This card can be used to Ritual Summon any \"Vendread\" Ritual Monster from your hand or GY. You must also Tribute monsters from your hand or field, and/or banish Zombie monsters from your GY, whose total Levels equal or exceed the Level of the Ritual Monster you Ritual Summon. If \"Revendread Slayer(s",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "vendread" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "grave", "banished", "hand", "monster" }, filter = { race = "Zombie", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
