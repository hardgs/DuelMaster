-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45410988, "Red-Eyes Transmigration", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card is used to Ritual Summon \"Lord of the Red\". You must also Tribute monsters from your hand or field, and/or banish \"Red-Eyes\" monsters from your Graveyard, except \"Red-Eyes B. Chick\", whose total Levels equal 8 or more.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = { "hand", "deck" }, filter = { names = { "lord of the red" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "red-eyes" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
