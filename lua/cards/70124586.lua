-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70124586, "Holding Legs", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Summoned: Return all Set Spell and Trap Cards on the field to the hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap", faceUp = false }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "You can banish this card from your Graveyard, then target 1 Set Spell/Trap Card your opponent controls; that Set card cannot be activated until the end of your opponent's next turn.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap", faceUp = false } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
