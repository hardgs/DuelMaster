-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25343280, "Spirit of the Pharaoh", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned, you can Special Summon up to 4 Level 2 or lower Zombie-Type Normal Monsters from your Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { race = "Zombie", kind = "monster", levelMax = 2 }, n = { min = 4, max = 4 } }, pos = "attack" })
    end,
  }
end)
