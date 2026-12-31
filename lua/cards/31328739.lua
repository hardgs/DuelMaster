-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31328739, "Psi-Impulse", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Tribute 1 Psychic-Type monster. Return all cards in your opponent's hand to the Deck. Then, they draw 3 cards.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Psychic", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "hand", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 3, who = "me" })
    end,
  }
end)
