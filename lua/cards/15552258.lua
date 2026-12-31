-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15552258, "Half or Nothing", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During your opponent's Battle Phase (except during the Damage Step): Your opponent chooses 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Halve the ATK of all monsters they currently control, until the end of the Battl", "End the Battle Phase." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "scaleStat", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, key = "atk", factor = 0.5, dur = "permanent" })
      end
    end,
  }
end)
