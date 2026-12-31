-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11522479, "Battlin' Boxer Uppercutter", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is Normal or Special Summoned: You can add 1 \"Battlin' Boxer\" monster or 1 \"Counter\" Counter Trap from your Deck to your hand, except \"Battlin' Boxer Uppercutter\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "battlin' boxer", "counter" }, kind = "trap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is sent to the GY by card effect: You can activate 1 of these effects; \u{25cf} Special Summon 1 \"Battlin' Boxer\" monster from your GY, except \"Battlin' Boxer Uppercutter\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Set 1 \"Counter\" Counter Trap from your GY to your field." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "grave", filter = { names = { "counter" }, kind = "trap" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
