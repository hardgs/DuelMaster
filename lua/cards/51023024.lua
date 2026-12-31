-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51023024, "Reeshaddoll Wendi", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "FLIP: You can Special Summon 1 \"Shaddoll\" monster from your Deck in face-up or face-down Defense Position, except \"Reeshaddoll Wendi\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "shaddoll", "reeshaddoll wendi" }, kind = "monster", faceUp = false }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is sent to the GY by a card effect: You can Special Summon 1 \"Shaddoll\" monster from your Deck in face-down Defense Position, except \"Reeshaddoll Wendi\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "shaddoll", "reeshaddoll wendi" }, kind = "monster", faceUp = false }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
