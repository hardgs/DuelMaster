-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30109445, "Clown Crew Dristy", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Tributed: You can activate 1 of these effects (but you can only use each effect of \"Clown Crew Dristy\" once per turn); \u{25cf} Return all Link Monsters from the field and the GYs to the Extra Deck.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isLink = true }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
