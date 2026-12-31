-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93751476, "Brotherhood of the Fire Fist - Caribou", function(c)
  c:ignition{
    range = { "monster" },
    description = "During the End Phase, if this card is in the Graveyard because it was destroyed by a card effect and sent there this turn: You can Special Summon 1 Level 4 \"Fire Fist\" monster from your Deck, except \"Brotherhood of the Fire Fist - Caribou\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire fist" }, kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the Graveyard for the Synchro Summon of a \"Fire Fist\" monster: You can Set 1 \"Fire Formation\" Spell Card directly from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire formation" }, kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
