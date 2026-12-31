-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72328962, "Fabled Soulkius", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "If this card is in your GY: You can send 2 cards from your hand to the GY, except \"Fabled Soulkius\"; Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 2, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
