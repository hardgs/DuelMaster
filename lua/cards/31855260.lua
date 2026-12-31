-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31855260, "Myutant Cry", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase: Fusion Summon 1 \"Myutant\" Fusion Monster from your Extra Deck, by shuffling the Fusion Materials listed on it into the Deck, from among your cards on the field, in your GY, and/or your face-up banished cards.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "myutant" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "deck", "grave", "banished", "monster" }, filter = { isFusion = true, faceUp = true, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
