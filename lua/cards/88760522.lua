-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88760522, "Evo-Diversity", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Evoltile\" or \"Evolsaur\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "evoltile", "evolsaur" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
