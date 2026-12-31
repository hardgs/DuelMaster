-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74289646, "Royal Rhino with Deceitful Dice", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a card or effect is activated, even during the Damage Step (Quick Effect): You can roll a six-sided die, then apply the appropriate effect, depending on the Chain Link number of this effect.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "2: This card gains ATK equal to the result x 500 until the end of this turn.", "3: Inflict damage to your opponent equal to the result x 500.", "4+: Destroy cards on the field up to the result." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 500 })
      end
      if opt == 3 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
