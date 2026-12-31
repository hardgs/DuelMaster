-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3580032, "Merlin", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can only use each effect of \"Merlin\" once per turn.\n\u{25cf} You can Tribute this card; Special Summon 1 \"Noble Knight\" monster from your Deck. You cannot Special Summon monsters the turn you activate this effect, except \"Noble Knight\" monsters.\n\u{25cf} (Quick Effect): You can banish this card from your GY; ",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "noble knight" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "extraSummon", kind = "synchro", sel = { t = "search", who = "me", where = "extra", filter = { names = { "noble knight" }, kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
