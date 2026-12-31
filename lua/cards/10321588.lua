-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10321588, "Sunlight Unicorn", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can excavate the top card of your Deck, and if it is an Equip Spell Card, add it to your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
