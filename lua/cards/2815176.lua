-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2815176, "Zebufera, Vaalmonican Hallow Heathen", function(c)
  c:quick{
    range = { "grave", "banished" },
    speed = 2,
    description = "Once per opponent's turn (Quick Effect): You can target 1 of your \"Vaalmonica\" Normal Spells/Traps that is banished or in your GY; apply that card's activation effect.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "vaalmonica" }, kind = "spelltrap" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
