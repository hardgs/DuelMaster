-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10032958, "Divine Dragon - Excelion", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "When this card is Normal Summoned, it gets 1 of the following effects for each \"Divine Dragon - Excelion\" in your Graveyard when this effect resolves (your choice).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "These effects cannot accumulate.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "This card gains 1000 ATK.", "If this card destroys an opponent's monster by battle, it can attack once again ", "When this card destroys a monster by battle and sends it to the Graveyard, infli" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
      end
      if opt == 3 then
        kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
      end
    end,
  }
end)
