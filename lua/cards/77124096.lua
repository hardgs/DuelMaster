-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77124096, "Dark Contact", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects (but you can only use each effect of \"Dark Contact\" once per turn); \u{25cf} Fusion Summon 1 Fusion Monster from your Extra Deck that must be Special Summoned with \"Dark Fusion\", by shuffling its materials from your field, GY, and/or banishment into the Deck. (This is treated as",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "dark fusion" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "deck", "grave", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "supreme king's castle", "dark fusion" }, isFusion = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
