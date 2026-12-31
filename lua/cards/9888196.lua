-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9888196, "Ally of Justice Decisive Armor", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if your opponent controls a face-up LIGHT monster(s), you can activate 1 of these effects: \u{25cf} Select 1 Set card your opponent controls, and destroy it.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "opponent", where = "field", filter = { kind = "monster" } }, g) > 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send 1 card from your hand to the Graveyard to destroy all Spell/Trap Cards your", "Send all cards in your hand to the Graveyard to look at your opponent's hand and" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "hand", filter = { attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
      end
    end,
  }
end)
