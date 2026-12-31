-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23536866, "Gazer Shark", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your Graveyard, then target 2 Level 5 WATER monsters in your Graveyard, except \"Gazer Shark\"; Special Summon both those monsters, but their effects are negated.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "gazer shark" }, attribute = "WATER", kind = "monster", level = 5 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
