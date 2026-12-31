-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79816536, "Summoner's Art", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Add 1 Level 5 or higher Normal Monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMin = 5, isNormal = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
