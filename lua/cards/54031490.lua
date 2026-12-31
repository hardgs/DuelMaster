-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54031490, "Shien's Smoke Signal", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Add 1 Level 3 or lower \"Six Samurai\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "six samurai" }, kind = "monster", levelMax = 3 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
