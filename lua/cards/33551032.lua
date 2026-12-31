-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33551032, "Umbral Horror Unform", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard while attacking a monster: You can Special Summon 2 \"Umbral Horror\" monsters from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "umbral horror" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
