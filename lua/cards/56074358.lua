-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56074358, "Morphtronic Map", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a monster's battle position is changed, place 1 Morph Counter on this card. All \"Morphtronic\" monsters gain 300 ATK for each Morph Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Morph", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "morphtronic" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "When this card is destroyed and sent from the field to the Graveyard, you can Special Summon 1 \"Morphtronic\" monster from your Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "morphtronic" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
