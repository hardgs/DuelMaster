-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56779694, "Armor Wizard Pazoo", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Prophecy\" card.)\nIf this card is in your hand or GY: You can target 1 face-up monster you control; equip this card to it as an Equip Spell with the following effects.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "The equipped monster gains 2100 ATK/DEF while your LP are 4000 or less.", "When a card or effect activated by your opponent resolves, if you control a card" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 2100, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
