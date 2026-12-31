-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36320744, "Angelica, Princess of Noble Arms", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can add 1 \"Horn of Olifant\", or 1 card that mentions \"Infernoble Knight Emperor Charles\", from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "horn of olifant", "infernoble knight emperor charles" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a card or effect is activated that targets this card on the field, or when this card is targeted for an attack (Quick Effect): You can send 1 FIRE Warrior monster from your Deck to the GY, and if you do, banish this card (until the End Phase), then you can Special Summon 1 \"Roland\" monster from",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Warrior", attribute = "FIRE", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "roland" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
