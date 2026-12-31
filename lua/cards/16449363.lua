-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16449363, "Scrap Synchron", function(c)
  c:ignition{
    range = { "grave" },
    description = "If a monster(s) you control (that mentions \"Junk Warrior\" or is a Synchro Monster with \"Warrior\" in its original name) would be destroyed by battle or card effect, you can banish this card from your field or GY instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
