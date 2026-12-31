-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2648201, "ZW - Sleipnir Mail", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can target 1 \"Utopia\" monster you control; equip this monster from your hand or your side of the field to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "utopia" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "It gains 1000 ATK.",
    stat = { atk = 1000 },
  }
  c:ignition{
    range = { "grave" },
    description = "When this card you control is sent to your Graveyard because the equipped monster was destroyed by your opponent's card (by battle or card effect): You can target 1 \"Utopia\" monster in your Graveyard; Special Summon that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "utopia" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
