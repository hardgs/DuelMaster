-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38798785, "Echelon of the Fire Kings", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 3 FIRE monsters (1 Beast, 1 Beast-Warrior, 1 Winged Beast), 1 each from your hand, Deck, and GY, but their effects are negated, also destroy them during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Winged Beast", attribute = "FIRE", kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; this turn, your opponent cannot activate cards or effects when you Normal or Special Summon a \"Fire King\" monster(s).",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire king" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
