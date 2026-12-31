-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32603633, "Backs to the Wall", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Pay LP so that you only have 100 left; Special Summon as many \"Six Samurai\" monsters with different names from your GY as possible. You cannot Special Summon a monster with the same name as a monster you already control.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "six samurai" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
