-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5067884, "Dinomist Spinos", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "If another \"Dinomist\" card(s) you control would be destroyed by battle or an opponent's card effect, you can destroy this card instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 other \"Dinomist\" monster, then activate 1 of these effects; \u{25cf} This card can attack your opponent directly this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "dinomist" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "This card can make a second attack during each Battle Phase this turn." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
      end
    end,
  }
end)
