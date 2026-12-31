-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78716089, "Theorealize Ephemeral Lull", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Power Patron\" card.)\nBanish 1 \"Medius\" monster from your hand or face-up field; banish as many monsters on the field as possible that were Special Summoned from the Extra Deck, then you can Special Summon 1 \"Artmage\" monster from your GY. If you have 3 or more diff",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "artmage" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { names = { "medius" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
