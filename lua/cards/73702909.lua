-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73702909, "Little Trooper", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "If this card is destroyed by battle: You can Special Summon 1 Level 2 or lower Warrior-Type monster from your Deck in face-down Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Warrior", kind = "monster", levelMax = 2 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
