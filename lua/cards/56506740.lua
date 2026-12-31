-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56506740, "Primite Lordly Lode", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: Add 1 \"Primite\" card from your Deck to your hand, except \"Primite Lordly Lode\". You can declare 1 Normal Monster Card name; Special Summon 1 declared Normal Monster from your hand, Deck, or GY in Defense Position, also you cannot activate the effects of Special Summoned ",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "defense" })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "primite" }, kind = "monster" }, n = { min = 1, max = 1 } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
