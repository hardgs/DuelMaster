-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98045062, "Enemy Controller", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 face-up monster your opponent controls; change that target's battle pos", "Tribute 1 monster, then target 1 face-up monster your opponent controls; take co" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
      end
    end,
  }
end)
