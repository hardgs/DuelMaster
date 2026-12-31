-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1122030, "Artmage Vandalism -Assault-", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 \"Medius the Pure\" from your Deck to your hand. You can target 1 face-up monster you control; if that face-up monster would be used as Fusion Material this turn, it can be treated as an \"Artmage\" monster. If \"Artmage Academic Arcane Arts Acropolis\" you contr",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
