-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70534340, "Lubellion the Searing Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Fusion Summoned: You can discard 1 card; Fusion Summon 1 Level 8 or lower Fusion Monster from your Extra Deck, except \"Lubellion the Searing Dragon\", by shuffling Fusion Materials mentioned on it into the Deck, from your monsters on the field, GY, and/or face-up banished cards.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", levelMax = 8, isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "deck", "grave", "banished", "monster" }, filter = { kind = "monster", isFusion = true, faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
