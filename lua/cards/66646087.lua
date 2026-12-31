-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66646087, "Super Quantal Fairy Zetan", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Super Quant\" monster, except \"Super Quantal Fairy Zetan\", and this card is in your hand: You can Special Summon this card, then you can make this card's Level the same as 1 \"Super Quant\" monster you control.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "super quant" }, kind = "monster" } }, g) > 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card and send 1 \"Super Quant\" card from your Deck to the GY, except a DARK monster; Special Summon 1 \"Super Quant\" monster from your Deck, except \"Super Quantal Fairy Zetan\".",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "super quant" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "super quant" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
