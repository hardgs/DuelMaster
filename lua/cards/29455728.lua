-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29455728, "Twin Photon Lizard", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can Tribute this card; Special Summon, from your Graveyard, both of the Fusion Material Monsters used for the Fusion Summon of this card.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
