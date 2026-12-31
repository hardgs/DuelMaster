-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76937326, "Daigusto Laplampilica", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "synchro_summoned",
    description = "If this card is Synchro Summoned: You can Special Summon 1 \"Gusto\" monster from your hand and 1 \"Gusto\" monster from your Deck, but negate their effects, then immediately after this effect resolves, Synchro Summon 1 \"Gusto\" Synchro Monster using only those 2 monsters, also you cannot Special Summon ",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "gusto" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "extraSummon", kind = "synchro", sel = { t = "search", who = "me", where = "extra", filter = { names = { "gusto" }, kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
