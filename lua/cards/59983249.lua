-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59983249, "Monarchic Perfection", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per Chain, if your opponent Special Summons a monster(s), and you control a Tribute Summoned monster (except during the Damage Step): You can banish 1 \"Monarch\" Spell/Trap from your GY, then activate 1 of these effects (but you can only use each effect of \"Monarchic Perfection\" once per turn); ",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "monarch" }, kind = "spelltrap" } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy up to 2 Spells/Traps on the field.", "Discard 1 random card from your opponent's hand.", "Destroy 1 face-down card on the field.", "Place 1 card from the field on top of the Deck.", "Banish 1 card on the field." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 2 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "discard", n = 1, filter = {} })
      end
      if opt == 3 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { faceUp = false }, n = { min = 1, max = 1 } } })
      end
      if opt == 4 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "top" })
      end
      if opt == 5 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
