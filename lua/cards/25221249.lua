-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25221249, "Battlewasp - Nest", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your \"Battlewasp\" monster is targeted for an attack: Special Summon 1 \"Battlewasp\" monster from your hand or Deck, and if you do, place 1 counter on this card, then end the Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "battlewasp" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card has 2 or more counters during the End Phase, send it to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
