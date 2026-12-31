-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78058681, "Kewl Tune Synchro", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Add 1 \"Kewl Tune\" card from your Deck to your hand, except \"Kewl Tune Synchro\", then immediately after this effect resolves, you can Synchro Summon 1 Tuner Synchro Monster. You cannot Special Summon for the rest of this turn after this card resolves, except Tuners. You can activate up to 2 \"Kewl Tun",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "kewl tune" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "extraSummon", kind = "synchro", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isSynchro = true, isTuner = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
