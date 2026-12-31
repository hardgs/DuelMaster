-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36099620, "Realm of Light", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a card(s) is sent from your Deck to the Graveyard, place 1 Shine Counter on this card. All \"Lightsworn\" monsters gain 100 ATK for each Shine Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Shine", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "lightsworn" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 100, dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this card would be destroyed by a card effect, remove 2 Shine Counters from this card instead.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "Shine", n = 2, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
