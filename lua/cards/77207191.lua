-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77207191, "Berfomet", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card is Normal or Flip Summoned: You can add 1 \"Gazelle the King of Mythical Beasts\" from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gazelle the king of mythical beasts" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
