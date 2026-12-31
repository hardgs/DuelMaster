-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(220414, "Performapal Turn Trooper", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "At the start of your Battle Phase: You can place 1 counter on this card (max. 2).",
    condition = function(g) return (g.phase == "battle" or ("battle" == "main1" and g.phase == "main2")) and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "1: Once per turn, when an opponent's monster declares an attack: You can negate ", "2: You can Tribute this card; banish all monsters on the field, until your oppon" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
