-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40235813, "Dark Time Wizard", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects (but you can only use each effect of \"Dark Time Wizard\" once per turn); \u{25cf} Add 1 card that mentions \"Dark Time Wizard\" from your Deck to your hand, except \"Dark Time Wizard\", also during the End Phase of this turn, add 1 \"Dark Time Wizard\" from your GY to your hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Toss a coin and call it. If you call it right, destroy as many monsters your opp" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
