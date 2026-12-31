-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60806437, "UFO Turtle", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard: You can Special Summon 1 FIRE monster with 1500 or less ATK from your Deck, in face-up Attack Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "FIRE", kind = "monster", atkMax = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
