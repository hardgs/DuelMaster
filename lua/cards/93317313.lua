-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93317313, "D/D Defense Soldier", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of these effects; \u{25cf} Target 1 \"D/D\" card in your Pendulum Zone; Special Summon it.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Banish 1 \"D/D\" monster from your GY; if your \"D/D/D\" monster attacks this turn, " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "d/d" }, kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
