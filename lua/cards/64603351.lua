-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64603351, "Levia-Dragon of Atlantis - Daedalus", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control \"Atlantis, City of the Sea Dragon\" or \"Umi\": You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can send up to 3 face-up \"Umi\" you control to the GY; add that many cards that mention \"Atlantis, City of the Sea Dragon\" from your Deck to your hand, except Level 7 monsters, then you can send 1 card on the field to the GY.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "umi" }, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "atlantis, city of the sea dragon" }, race = "Dragon" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
