-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63926180, "Sacred Spirit Sword Aiwass", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects, but you cannot declare attacks for the rest of this turn, except with Fusion Monsters; \u{25cf} Special Summon 1 \"Aiwass, Divine Spirit of the Law\" from your Deck or GY.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Take 1 \"Aleister\" monster from your Deck, and either send it to the GY or banish", "Look at 3 random face-down cards in your opponent's Extra Deck, and if you do, b" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
