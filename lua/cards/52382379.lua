-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52382379, "Nemleria Dream Devourer - Reveil", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your hand or GY: You can banish 3 cards from your Extra Deck face-down, except \"Dreaming Nemleria\"; Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 other Level 10 Beast monster from your hand or face-up field to the GY; Set 1 \"Nemleria\" Trap directly from your Deck.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "nemleria" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
