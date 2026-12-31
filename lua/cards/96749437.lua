-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96749437, "Ars Magna DoomZ", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can destroy, or banish, 1 card you control, then you can shuffle up to 2 cards from any GY(s) into the Deck.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "grave", filter = {}, n = { min = 1, max = 2 } }, pos = "shuffle" })
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    description = "You can banish this card from your GY; Special Summon 1 \"DoomZ\" monster from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "doomz" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
