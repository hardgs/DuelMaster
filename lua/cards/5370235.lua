-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5370235, "Cyberdark Chimera", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 Spell/Trap; add 1 \"Power Bond\" from your Deck to your hand, you can only use Dragon or Machine \"Cyber\" monsters as Fusion Material this turn, also once when you Fusion Summon this turn, you can also banish monster(s) from your GY as material.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "power bond" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY: You can send 1 \"Cyberdark\" monster from your Deck to the GY, with a different name from the cards in your GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "cyberdark" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
