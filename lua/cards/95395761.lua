-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95395761, "Inzektor Ant", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn: You can equip 1 \"Inzektor\" monster from your hand or Graveyard to this card. While this card is equipped to a monster, that monster's Level is increased by 3, also it gains ATK and DEF equal to this card's ATK and DEF. If the equipped monster would be destroyed, you can destroy this E",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
