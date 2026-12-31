-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92586237, "Bujin Mahitotsu", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can send 1 other \"Bujin\" card from your hand to the GY; Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "bujin" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    description = "You can activate 1 of these effects; \u{25cf} Send 1 \"Bujin\" monster from your hand to the GY; add 1 \"Bujin\" monster with a different name from your GY to your hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Banish 1 \"Bujin\" monster from your GY; send 1 \"Bujin\" monster with a different n" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "bujin" }, kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "bujin" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
