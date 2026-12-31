-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31533473, "Clown Crew Diabolo", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "2 monsters with the same Attribute but different Types\nIf your Tribute Summoned monster attacks a Defense Position monster, inflict double piercing battle damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Tributed: You can activate 1 of these effects (but you can only use each effect of \"Clown Crew Diabolo\" once per turn); \u{25cf} Return all Fusion Monsters from the field and the GYs to the Extra Deck.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Set 1 \"Clown Crew\" Trap from your Deck." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "clown crew" }, kind = "trap" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
