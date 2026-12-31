-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38680149, "Mind Trust", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Tribute 1 Level 2 or higher monster. Add 1 Tuner Monster from your Graveyard to your hand whose Level is less than or equal to half of the Tributed monster's.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", levelMin = 2 }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
