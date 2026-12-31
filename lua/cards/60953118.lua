-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60953118, "Arcana Force XIV - Temperance", function(c)
  c:ignition{
    range = { "hand" },
    description = "During damage calculation, in either player's turn: You can discard this card; you take no Battle Damage from that battle.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "When this card is Summoned: Toss a coin and apply this effect.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
