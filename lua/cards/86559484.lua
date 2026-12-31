-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86559484, "Xyz-Raypierce", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 1 Dragon-Type monster and 1 Wyrm-Type monster from your Graveyard; Special Summon 1 \"Xyz-Raypierce\" from your hand or Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { race = "Dragon", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "xyz-raypierce" }, kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from the field to the Graveyard: You can inflict 500 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
