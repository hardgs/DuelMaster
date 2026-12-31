-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1781310, "Fuh-Rin-Ka-Zan", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When there are face-up WIND, WATER, FIRE and EARTH monster(s) on the field: Apply 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy all monsters your opponent controls.", "Destroy all Spell and Trap Cards your opponent controls.", "Discard 2 random cards from your opponent's hand.", "Draw 2 cards." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
      end
      if opt == 3 then
        kit.op(g, { op = "discard", n = 2, filter = {} })
      end
      if opt == 4 then
        kit.op(g, { op = "draw", n = 2, who = "me" })
      end
    end,
  }
end)
