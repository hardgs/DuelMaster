-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91957038, "Fairy Tale Tails", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal 1 Spellcaster monster in your hand with 1850 ATK and a different name than the monsters you control; immediately after this effect resolves, Normal Summon/Set it. The first time each turn you would take battle or effect damage while you control a Spellcaster monster(s) with 1850 origi",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
