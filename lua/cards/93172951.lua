-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93172951, "Clown Crew Meteor", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your opponent cannot activate cards or effects when you Tribute Summon a monster.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Tributed: You can activate 1 of these effects (but you can only use each effect of \"Clown Crew Meteor\" once per turn); \u{25cf} Return all Synchro Monsters from the field and the GYs to the Extra Deck.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "You can target 1 \"Clown Crew\" card in your GY, except \"Clown Crew Meteor\"; add i" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
