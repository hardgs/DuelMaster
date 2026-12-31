-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79814787, "The White Stone of Legend", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "If this card is sent to the GY: Add 1 \"Blue-Eyes White Dragon\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "blue-eyes white dragon" }, race = "Dragon" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
