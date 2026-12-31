-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27483935, "Ancient Gear Commander", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you Normal or Special Summon \"Ancient Gear Golem\" (except during the Damage Step): You can Special Summon 1 \"Ancient Gear Golem\" from your hand or GY, ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "ancient gear golem" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; place 1 \"Ancient Gear\" Continuous Trap from your hand face-up on your field.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
