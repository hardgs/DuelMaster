-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90098000, "Warchief of Atlantis", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can discard this card; add 1 Spell/Trap that mentions \"Atlantis, City of the Sea Dragon\" from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "atlantis, city of the sea dragon" }, race = "Dragon", kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If you control \"Umi\" and this card is in your GY: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
