-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57940938, "Firewall Phantom", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY as material for the Link Summon of a Cyberse monster: You can add 1 \"Cynet\" Spell/Trap from your Deck to your hand, then discard 1 card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "cynet" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; during the End Phase of this turn, shuffle 1 Cyberse monster from your GY into the Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Cyberse", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
