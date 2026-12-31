-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86553594, "Discordance of the Tistina", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Activate 1 of these effects; \u{25cf} If you control a \"Tistina\" monster: Banish 1 card from your opponent's GY, face-down.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "If you control a \"Tistina\" monster Special Summoned from the Extra Deck: Banish " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = {}, n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
