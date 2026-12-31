-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11050415, "Super Hippo Carnival", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Special Summon 1 \"Performapal Hip Hippo\" from your hand, Deck, or Graveyard, then you can Special Summon as many \"Hippo Tokens\" (Beast-Type/EARTH/Level 1/ATK 0/DEF 0) as possible, but they cannot be Tributed, and monsters your opponent controls cannot target monsters for attacks for the rest of this",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Performapal Hip Hippo\" from your hand, Deck, or Graveyard, then you can Special Summon as many \"Hippo Tokens", atk = 0, def = 0, level = 1, attribute = "EARTH" })
      kit.op(g, { op = "token", count = 1, name = "monsters from the Extra Deck while a \"Hippo", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
end)
