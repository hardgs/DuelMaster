-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1050684, "Scrapyard", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Add 1 \"Scrap\" Tuner monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "scrap" }, kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
