-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31000575, "Conscription", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Excavate the top card of your opponent's Deck, and if it is a monster that can be Normal Summoned/Set, Special Summon it to your field. Otherwise, add that card to your opponent's hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
