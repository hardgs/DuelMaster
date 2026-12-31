-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5438492, "Warrior Lady of the Wasteland", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard: You can Special Summon 1 EARTH Warrior-Type monster with 1500 or less ATK from your Deck, in face-up Attack Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Warrior", attribute = "EARTH", kind = "monster", atkMax = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
