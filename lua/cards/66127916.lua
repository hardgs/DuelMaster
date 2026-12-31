-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66127916, "Fusion Reserve", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Reveal 1 Fusion Monster in your Extra Deck, add 1 of the Fusion Materials whose name is specifically listed on that card from your Deck to your hand, then you can add 1 \"Polymerization\" from your Graveyard to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { isFusion = true }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "polymerization" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
