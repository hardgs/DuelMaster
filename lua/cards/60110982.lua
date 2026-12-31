-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60110982, "Armityle the Chaos Phantasm - Phantom of Fury", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can give control of this card to your opponent.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "self", n = { min = 1, max = 99, all = true } }, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase, if this card's control was changed this turn: Banish all cards you control, then the owner of this card can Special Summon 1 \"Armityle the Chaos Phantasm\" from their Extra Deck, ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "armityle the chaos phantasm" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
