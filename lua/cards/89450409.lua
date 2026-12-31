-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89450409, "Dragunity Whirlwind", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If only your opponent controls a monster: You can Special Summon 1 \"Dragunity\" Tuner and 1 Winged Beast \"Dragunity\" monster from your Deck, but negate their effects, then if your opponent controls a monster that was Special Summoned from the Extra Deck, immediately after this effect resolves you can",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dragunity" }, race = "Winged Beast", kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "extraSummon", kind = "synchro", sel = { t = "search", who = "me", where = "extra", filter = { names = { "dragunity" }, race = "Dragon", kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
