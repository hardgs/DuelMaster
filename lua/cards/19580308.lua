-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19580308, "D/D Lamia", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your hand or Graveyard: You can send 1 \"D/D\" or \"Dark Contract\" card from your hand or face-up from your field to the Graveyard, except \"D/D Lamia\"; Special Summon this card, but banish it when it leaves the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "d/d", "dark contract" }, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
