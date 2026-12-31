-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60025883, "Duel Link Dragon, the Duel Dragon", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can banish 1 \"Power Tool\" Synchro Monster or 1 Level 7 or 8 Dragon Synchro Monster from your Extra Deck; Special Summon 1 \"Duel Dragon Token\" with the same Type, Attribute, Level, ATK and DEF that monster had in the Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "duel dragon token" }, race = "Dragon", kind = "monster", isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While you control \"Duel Dragon Token\", your opponent's monsters cannot target this card for attacks, also your opponent cannot target this card with card effects.",
    props = { "cannot_be_targeted" },
  }
end)
