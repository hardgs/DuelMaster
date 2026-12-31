-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46052429, "Advanced Ritual Art", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card is used to Ritual Summon any 1 Ritual Monster. You must also send Normal Monsters from your Deck to the GY whose total Levels equal the Level of that Ritual Monster.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "field" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
