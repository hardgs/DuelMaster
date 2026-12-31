-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24362891, "Evo-Instant", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 Reptile-Type monster; Special Summon 1 \"Evolsaur\" monster from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Reptile", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "evolsaur" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
