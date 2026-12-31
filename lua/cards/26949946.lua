-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26949946, "Mecha Phantom Beast Jaculuslan", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "When this card is Synchro Summoned: You can Tribute \"Mecha Phantom Beast Tokens\" up to the number of cards in your opponent's hand; randomly discard cards from your opponent's hand, equal to the number of Tributed monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Other \"Mecha Phantom Beast\" monsters you control cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "mecha phantom beast" }, race = "Beast", kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card in its owner's possession is destroyed by your opponent (by battle or card effect): You can Set 1 Quick-Play Spell Card directly from your Deck.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spell", isQuickPlay = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
