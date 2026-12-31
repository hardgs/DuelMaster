-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55704856, "Cyberload Fusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Fusion Summon 1 Fusion Monster from your Extra Deck that lists a \"Cyber Dragon\" monster as material, by shuffling the Fusion Materials listed on it into the Deck, from among your cards on the field and/or your face-up banished cards, but monsters you control cannot attack for the rest of this turn, ",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "cyber dragon" }, race = "Dragon", kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "deck", "banished", "monster" }, filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
