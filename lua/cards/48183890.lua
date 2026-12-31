-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48183890, "Traptrix Atypus", function(c)
  c:continuous{
    range = { "monster" },
    description = "All \"Traptrix\" monsters you control gain 1000 ATK while you have a Normal Trap in your GY.",
    stat = { atk = 1000 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "traptrix" }, kind = "trap" }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target face-up cards your opponent controls, up to the number of Insect and Plant monsters you control; negate their effects (until the end of this turn), then you can apply this effect.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { race = "Insect", kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Banish 1 Normal Trap from your GY, and if you do, destroy 1 of those targeted fa" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { kind = "trap" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
