-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62017867, "Superheavy Samurai Gigagloves", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the Graveyard, and you have no Spell/Trap Cards in your Graveyard: You can look at 5 cards from the top of your Deck, then place them on the top of the Deck in any order.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "attack_declared",
    description = "When an opponent's monster declares a direct attack: You can banish this card from your Graveyard; excavate the top card of your Deck, and if it is a \"Superheavy Samurai\" monster, add it to your hand, and if you do, the attacking monster's ATK becomes 0.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "setStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "atk", value = 0 })
    end,
  }
end)
