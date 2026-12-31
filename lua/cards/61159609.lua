-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61159609, "Trismagistus", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "The first time each \"Magistus\" monster equipped with an Equip Card would be destroyed by battle each turn, it is not destroyed. You can only use 1 of the following effects of \"Trismagistus\" per turn, and only once that turn.\n\u{25cf} During your Main Phase: You can Special Summon 1 Level 4 Spellcaster mons",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Spellcaster", kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "magistus" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
