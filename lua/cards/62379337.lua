-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62379337, "Violet Witch", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card is destroyed by battle and sent to the Graveyard: Add 1 Plant-Type monster with 1500 or less DEF from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Plant", kind = "monster", defMax = 1500 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
