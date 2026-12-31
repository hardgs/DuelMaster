-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11317977, "Lunalight Black Sheep", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "You can discard this card, then activate 1 of these effects; \u{25cf} Add 1 \"Lunalight\" monster from your Graveyard to your hand, except \"Lunalight Black Sheep\".",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 \"Polymerization\" from your Deck to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "polymerization" } }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the Graveyard as a Fusion Material for a Fusion Summon: You can add to your hand, 1 face-up \"Lunalight\" Pendulum Monster from your Extra Deck or 1 \"Lunalight\" monster from your Graveyard, except \"Lunalight Black Sheep\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
