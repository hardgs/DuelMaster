-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7614732, "Greater Polymerization", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Fusion Summon 1 Fusion Monster from your Extra Deck, using 3 or more monsters from your hand or field as Fusion Material, and if you do, it gains these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "This card cannot be destroyed by card effects.", "If this card attacks a Defense Position monster, inflict piercing battle damage." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
      end
    end,
  }
end)
