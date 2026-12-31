-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32134638, "Dinomist Ankylos", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "Once, while this card is in your Pendulum Zone, you can negate an activated card effect that targets another \"Dinomist\" card(s) you control, then destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "Banish any monster destroyed by battle with a \"Dinomist\" monster you control.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "dinomist" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
