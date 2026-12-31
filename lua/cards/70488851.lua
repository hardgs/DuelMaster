-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70488851, "Vidolium the Unstable Power Patron of Unity", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of these effects; \u{25cf} Destroy this card, and if you do, Special Summon 1 \"Power Patron\" monster from your hand or GY.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy this card, also for the rest of this turn, \"Power Patron\" monsters you c" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 5000, dur = "end_turn" })
      end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Unaffected by monster effects, except \"Power Patron\" monsters.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is added to your Extra Deck face-up: You can add 1 \"Power Patron\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "power patron" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: Banish (face-down) all cards in the GYs.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = false }, n = { min = 1, max = 99, all = true } }, faceDown = true })
    end,
  }
end)
