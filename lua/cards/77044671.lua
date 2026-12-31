-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77044671, "Pyramid Turtle", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the GY: You can Special Summon 1 Zombie monster with 2000 or less DEF from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Zombie", kind = "monster", defMax = 2000 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
