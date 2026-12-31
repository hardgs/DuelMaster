-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54359696, "Stoic of Prophecy", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "When this card is sent to the Graveyard: Add 1 Level 3 \"Prophecy\" monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "prophecy" }, kind = "monster", level = 3 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
