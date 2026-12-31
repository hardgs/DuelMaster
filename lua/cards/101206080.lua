-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(101206080, "Fireworks Celebration", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card by placing 5 Celebration Counters on it. If a monster(s) is Special Summoned from the Extra Deck, and/or a card(s) is sent from the Deck to the GY, by a Spell/Trap effect: Remove 1 Celebration Counter from this card, then, if there are no Celebration Counters on it, destroy it, an",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "Celebration", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "celebration" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
