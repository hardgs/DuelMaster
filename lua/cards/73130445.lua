-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73130445, "Performapal Lizardraw", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have a \"Performapal\" card in your other Pendulum Zone, except \"Performapal Lizardraw\": You can destroy this card, and if you do, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
