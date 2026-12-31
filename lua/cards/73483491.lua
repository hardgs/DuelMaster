-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73483491, "Vindikite R-Genex", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle, you can add 1 \"Genex\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "genex" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
