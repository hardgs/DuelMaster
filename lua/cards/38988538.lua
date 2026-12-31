-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38988538, "Dinomist Plesios", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "Once, while this card is in your Pendulum Zone, you can negate an activated card effect that targets another \"Dinomist\" card(s) you control, then destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "All face-up monsters your opponent controls lose 100 ATK and DEF for each \"Dinomist\" card you control.",
    stat = { atk = -100, def = -100 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ names = { "dinomist" }, kind = "monster", faceUp = true }, t, g) end,
  }
end)
