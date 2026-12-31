-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71519605, "Oshaleon", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard, you can add 1 Reptile-Type monster with 500 or less ATK from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Reptile", kind = "monster", atkMax = 500 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
