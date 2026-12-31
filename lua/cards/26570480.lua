-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26570480, "Madolche Chickolates", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card in your possession is destroyed by your opponent's card (either by battle or by card effect) and sent to your Graveyard: Shuffle this card into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when the battle position of a \"Madolche\" monster(s) you control is changed (and is now face-up), while this card is face-up on the field (except during the Damage Step): You can target 1 monster on the field; change it to face-up Defense Position, and if you do, unless it is a \"Madolche\" monster, it",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
end)
