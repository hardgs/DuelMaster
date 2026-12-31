-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46261704, "Galactikuriboh", function(c)
  c:ignition{
    range = { "hand" },
    description = "(This card is always treated as a \"Galaxy\" card.)\nWhen an opponent's monster declares an attack: You can discard this card; Special Summon 1 \"Galaxy-Eyes Photon Dragon\" from your hand or Deck, then change the attack target to it, then you can attach this card from the GY to 1 Xyz Monster on the fiel",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "galaxy-eyes photon dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If a \"Photon\" or \"Galaxy\" monster(s) you control would be destroyed by battle or an opponent's card effect, you can banish this card from your GY instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
