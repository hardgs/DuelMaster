-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2819435, "Pacifis, the Phantasm City", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "(This card's name is always treated as \"Umi\".)\nYou cannot Normal or Special Summon Effect Monsters the turn you activate either of this card's effects (even if this card leaves the field).",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you Normal or Special Summon exactly 1 Normal Monster (and no other cards): Add 1 \"Phantasm Spiral\" card from your Deck to your hand. If your opponent activates a card or effect (except during the Damage Step), and you control no Tokens: You can Special Summon 1 \"Phantasm Spiral Token\" (Wyrm-Type",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "phantasm spiral" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "token", count = 1, name = "Phantasm Spiral", atk = 0, def = 0, level = 8, attribute = "WATER" })
    end,
  }
end)
