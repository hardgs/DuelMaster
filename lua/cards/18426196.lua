-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18426196, "Noble Knight Joan", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks, it loses 300 ATK during the Damage Step only.",
    stat = { atk = -300 },
  }
  c:ignition{
    range = { "hand", "grave" },
    description = "If this card in your possession is destroyed by your opponent's card (either by battle or by card effect) and sent to your Graveyard: You can send 1 card from your hand to the Graveyard then target 1 Level 4 or lower Warrior-Type monster in your Graveyard; add that target to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Warrior", kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
