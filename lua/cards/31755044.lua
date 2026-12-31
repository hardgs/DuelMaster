-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31755044, "Zoodiac Whiptail", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "You can target 1 Beast-Warrior Xyz Monster you control; attach this card from your hand or field to it as material.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Beast-Warrior", kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "If this card battles an opponent's monster, after damage calculation: Banish tha" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
