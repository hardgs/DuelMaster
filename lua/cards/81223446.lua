-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81223446, "Necro Fusion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Fusion Summon 1 Fusion Monster from your Extra Deck, by banishing Fusion Materials listed on it from your GY face-down, but it cannot attack this turn.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "grave", filter = { isFusion = true, faceUp = false, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
