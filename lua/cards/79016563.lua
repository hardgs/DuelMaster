-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79016563, "Binary Sorceress", function(c)
  c:ignition{
    range = { "monster" },
    description = "2 monsters, except Tokens\nThis card gains these effects based on the number of monsters co-linked to this card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1+: When a monster co-linked to this card battles your opponent's monster and in", "2: Once per turn (Quick Effect): You can target 2 face-up monsters you control; " }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "scaleStat", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, key = "atk", factor = 0.5, dur = "end_turn" })
      end
    end,
  }
end)
