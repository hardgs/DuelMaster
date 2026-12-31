-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35514096, "Lord British Space Fighter", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle, select and activate 1 of these effects: \u{25cf} You can attack once again in a row.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Select and destroy 1 Set card on the field.", "Special Summon 1 \"Multi Token\" (Machine-Type/LIGHT/Level 4/ATK 1200/DEF 1200)." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { faceUp = false }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "token", count = 1, name = "Multi", atk = 0, def = 0, level = 4, attribute = "LIGHT" })
      end
    end,
  }
end)
