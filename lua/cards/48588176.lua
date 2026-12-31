-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48588176, "Danipon", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the GY: You can add 1 Insect monster with 1000 or less DEF from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Insect", kind = "monster", defMax = 1000 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
