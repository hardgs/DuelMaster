-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38412161, "Chow Sai the Ghost Stopper", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card is sent from the field to your GY: You can target 1 Spell/Trap in your opponent's GY; banish it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
