-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19594506, "Neo Space Pathfinder", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can discard this card to the Graveyard to add 1 \"Neo Space\" from your Deck or Graveyard to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "neo space" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
