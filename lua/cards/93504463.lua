-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93504463, "Evolutionary Bridge", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a monster you control is targeted for an attack: Target 1 \"Evoltile\" monster in your Graveyard; Special Summon that target, then switch the attack target to that monster and conduct damage calculation.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "evoltile" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
