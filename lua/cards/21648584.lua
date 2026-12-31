-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21648584, "Raidraptor - Readiness", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "This turn, \"Raidraptor\" monsters you control cannot be destroyed by battle. If you have a \"Raidraptor\" monster in your Graveyard: You can banish this card from your Graveyard; you take no damage this turn.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
