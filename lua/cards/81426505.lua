-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81426505, "Six Strike - Triple Impact", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control 3 or more face-up \"Six Samurai\" monsters, you can activate 1 of these effects: \u{25cf} Destroy all face-up monsters your opponent controls.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy all face-up Spell/Trap Cards your opponent controls.", "Destroy all Set Spell/Trap Cards your opponent controls." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap", faceUp = true }, n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap", faceUp = false }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
