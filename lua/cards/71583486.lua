-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71583486, "Outstanding Dog Mary", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY: You can activate 1 of these effects; \u{25cf} Place this card on the bottom of your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 \"Outstanding Dog Marron\" from your Deck to your hand, and if you do, place" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "outstanding dog marron" } }, n = { min = 1, max = 1 } }, reveal = true })
        kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "top" })
      end
    end,
  }
end)
