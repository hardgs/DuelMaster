-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87091930, "Raider's Unbreakable Mind", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"The Phantom Knights\" and \"Raidraptor\" card.)\nIf you Xyz Summon using a DARK Xyz Monster as material: You can target 1 card on the field; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this face-up card in the Spell & Trap Zone is destroyed by a card effect: You can Set 1 \"Rank-Up-Magic\" Spell directly from your Deck or GY.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "rank-up-magic" }, kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
