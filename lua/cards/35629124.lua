-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35629124, "Kidmodo Dragon", function(c)
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the Graveyard: You can Special Summon 1 Dragon-Type monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
