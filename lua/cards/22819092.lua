-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22819092, "Fish Sonar", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 Level 7 or lower monster from your Deck to your hand, that mentions \"Umi\", or is a WATER Normal Monster, then if \"Umi\" is on the field, you can Special Summon 1 WATER Normal Monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMax = 7 }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "WATER", kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
