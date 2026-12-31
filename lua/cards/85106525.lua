-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85106525, "Bonfire", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 Level 4 or lower Pyro monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Pyro", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
