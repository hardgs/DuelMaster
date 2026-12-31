-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80088625, "Binary Blader", function(c)
  c:ignition{
    range = { "monster" },
    description = "This card gains these effects based on the number of monsters co-linked to this card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1+: When this card declares an attack on an opponent's monster: You can activate", "2: After damage calculation, if this card battled an opponent's monster: You can" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
