-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85497611, "Odd-Eyes Wizard Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "If this card is in your hand: You can Tribute 1 DARK monster; send 1 \"Odd-Eyes Dragon\" from your hand, Deck, or face-up field to the GY, and if you do, Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "DARK", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card in your possession is destroyed by an opponent's card and sent to your GY: You can Special Summon 1 \"Odd-Eyes\" monster from your Deck or GY, except \"Odd-Eyes Wizard Dragon\", then you can add 1 \"Spiral Flame Strike\" from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "odd-eyes" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "spiral flame strike" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
