-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72490637, "Dowsing Fusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Fusion Summon 1 Fusion Monster from your Extra Deck, by banishing Fusion Materials listed on it from your GY. Only Pendulum Monsters can be used as Fusion Material for this card's effect.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "grave", filter = { isFusion = true, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
