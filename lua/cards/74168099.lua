-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74168099, "Brotherhood of the Fire Fist - Horse Prince", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "When this card is Synchro Summoned: You can Special Summon 1 Level 3 FIRE monster from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "FIRE", kind = "monster", level = 3 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
