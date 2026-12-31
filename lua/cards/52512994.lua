-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52512994, "Kasha", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If this card is Special Summoned: Shuffle as many other monsters on the field as possible into the Deck, and if you do, this card's ATK becomes 1000 x the number of face-up monsters shuffled into the Deck this way, whose original Type was Zombie.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "setStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "atk", value = 1000 })
    end,
  }
end)
