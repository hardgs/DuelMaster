-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85679527, "Cosmo Brain", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 Effect Monster; Special Summon 1 Normal Monster from your hand or Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster", isEffect = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
