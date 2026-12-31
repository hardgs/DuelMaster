-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59805313, "Volcanic Rimfire", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY: You can activate 1 of these effects (but you can only use each effect of \"Volcanic Rimfire\" once per turn); \u{25cf} Banish this card from your GY, and if you do, send 1 \"Volcanic\" monster from your Deck to the GY, except \"Volcanic Rimfire\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Banish 1 \"Blaze Accelerator\" card from your face-up field or GY, and if you do, " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "blaze accelerator" }, faceUp = true }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
