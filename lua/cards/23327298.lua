-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23327298, "Parallel Selection", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a Synchro Monster you control is destroyed by your opponent's card (either by battle or by card effect) and sent to the Graveyard. Select 1 of your removed from play Spell Cards and add it to your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
