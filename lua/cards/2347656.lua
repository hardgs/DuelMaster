-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2347656, "Lovely Labrynth of the Silver Castle", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can target 1 Normal Trap in your GY; Set it to your field, but it cannot be activated unless you control a Fiend monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "trap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If another monster(s) leaves the field by your Normal Trap effect (except during the Damage Step): You can destroy 1 card in your opponent's hand (at random) or their field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
