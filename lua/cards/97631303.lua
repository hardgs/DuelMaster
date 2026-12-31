-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97631303, "Magicians' Souls", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your hand: You can send 1 Level 6 or higher Spellcaster monster from your Deck to the GY, then activate 1 of these effects; \u{25cf} Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { race = "Spellcaster", kind = "monster", levelMin = 6 } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send this card to the GY, then, you can Special Summon 1 \"Dark Magician\" or 1 \"D" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "dark magician", "dark magician girl" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
