-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91152455, "Flame Coating Metalmorph", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 face-up monster that mentions \"Max Metalmorph\"; Special Summon 1 monster that cannot be Normal Summoned/Set and mentions \"Max Metalmorph\" from your Deck, ignoring its Summoning conditions, then you can equip this card to it with the following effect.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "max metalmorph" }, kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "If the equipped monster would be destroyed by battle or card effect, you can sen" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
