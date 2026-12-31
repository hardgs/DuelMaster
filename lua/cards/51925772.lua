-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51925772, "Dread Dragon", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard, you can add 1 Level 3 or lower Dragon-Type monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dragon", kind = "monster", levelMax = 3 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
