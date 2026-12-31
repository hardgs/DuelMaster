-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5833312, "Duel Academy", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card gains these effects based on the Types of monsters on the field.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Warrior, Beast, or Pyro: Once per turn, if you activate a Trap Card: You can tar", "Dinosaur, Sea Serpent, or Thunder: Once per turn, if you activate a Spell Card: ", "Machine, Fairy, or Fiend: Once per turn, if you activate a monster effect: You c" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "damage", n = 1000, who = "opponent" })
      end
      if opt == 3 then
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
      end
    end,
  }
end)
