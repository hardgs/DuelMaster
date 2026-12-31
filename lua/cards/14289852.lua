-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14289852, "Catapult Zone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a monster you control would be destroyed by battle, you can send 1 Rock-Type monster from your Deck to the Graveyard instead.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Rock", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
