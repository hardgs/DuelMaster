-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73046708, "Armored Xyz", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 face-up monster you control and 1 Xyz Monster in your GY; equip that monster from your GY to that monster on the field as an Equip Spell with these effects.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster", isXyz = true, faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Change the equipped monster's ATK to this card's ATK.", "The equipped monster gains this card's Attribute.", "At the end of the Damage Step, if the equipped monster attacked: You can send th" }, "Choose an effect")
      if opt == 3 then
        kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
      end
    end,
  }
end)
