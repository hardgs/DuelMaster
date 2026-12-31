-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11398951, "Machine Angel Absolute Ritual", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card can be used to Ritual Summon any \"Cyber Angel\" Ritual Monster. You must also Tribute monsters from your hand or field and/or shuffle Fairy or Warrior-Type monsters from your Graveyard into the Deck, whose total Levels exactly equal the Level of the Ritual Monster you Ritual Summon.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = "hand", filter = { names = { "cyber angel" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "deck", "grave", "hand", "monster" }, filter = { race = "Warrior", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
