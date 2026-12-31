-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21082832, "Chaos Form", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card can be used to Ritual Summon any \"Chaos\" or \"Black Luster Soldier\" Ritual Monster. You must also Tribute monsters from your hand or field and/or banish \"Blue-Eyes White Dragon\" or \"Dark Magician\" from your GY, whose total Levels exactly equal the Level of the \"Chaos\" or \"Black Luster Soldi",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = "hand", filter = { names = { "chaos", "black luster soldier" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "grave", "banished", "hand", "monster" }, filter = { names = { "blue-eyes white dragon", "dark magician" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
