-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98696958, "Dark Corridor", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Dark World\" monster from your Deck to your hand, then discard 1 card.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dark world" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
