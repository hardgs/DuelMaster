-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9780364, "Gladiator Taming", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If a face-up \"Gladiator Beast\" monster is on the field, activate 1 of these effects: \u{25cf} Select 1 face-up monster your opponent controls, and change its battle position.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Select 1 face-up \"Gladiator Beast\" monster your opponent controls, and take cont" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
      end
    end,
  }
end)
