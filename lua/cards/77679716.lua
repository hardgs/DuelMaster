-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77679716, "Superheavy Samurai Soulbreaker Armor", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can target 1 \"Superheavy Samurai\" monster you control; equip this monster from your hand or your side of the field to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "superheavy samurai" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card is in your Graveyard: You can banish all \"Superheavy Samurai Soulbreaker Armors\" from your Graveyard, then target 1 \"Superheavy Samurai\" monster on the field whose current DEF is lower than its original DEF; inflict damage to your opponent equal to the difference between its current and",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "superheavy samurai soulbreaker armors" } } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "superheavy samurai" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "def", mult = 1 })
    end,
  }
end)
