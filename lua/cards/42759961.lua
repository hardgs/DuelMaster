-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42759961, "Clown Crew Flair", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal this card in your hand; add 1 \"Clown Crew\" card from your Deck to your hand, except a Ritual Monster, then discard 1 card.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "clown crew" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Tributed: You can activate 1 of these effects (but you can only use each of these effects of \"Clown Crew Flair\" once per turn); \u{25cf} Shuffle all Ritual Monsters from the field and the GYs into the Deck.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Change 1 Effect Monster on the field to face-down Defense Position." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isEffect = true }, n = { min = 1, max = 1 } }, pos = "facedown" })
      end
    end,
  }
end)
