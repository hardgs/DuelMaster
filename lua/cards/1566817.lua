-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1566817, "Cupid Serve", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by the activated effects of monsters, except monsters whose Level is equal or lower than this card.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish up to 3 cards from your GY; increase this card's Level by that number, until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
