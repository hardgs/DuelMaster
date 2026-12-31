-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78243409, "The Thing in the Crater", function(c)
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "destroyed",
    description = "When this card is destroyed and sent from the field to the Graveyard, you can Special Summon 1 Pyro-Type Monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Pyro", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
