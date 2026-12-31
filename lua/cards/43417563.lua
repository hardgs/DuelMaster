-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43417563, "Commencement Dance", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card is used to Ritual Summon \"Performance of Sword\". You must also Tribute monsters whose total Level Stars equal 6 or more from the field or your hand.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = { "hand", "deck" }, filter = { names = { "performance of sword" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
