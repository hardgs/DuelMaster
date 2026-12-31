-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94446564, "Matching Outfits", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Both players reveal the top card of their Deck, and if they are the same type of card (Monster, Spell, or Trap), both players add them to their hands. Otherwise, banish them.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
