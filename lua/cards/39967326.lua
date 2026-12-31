-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39967326, "Revival of the Immortals", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Earthbound Immortal\" monster in your Graveyard; Special Summon it, but it cannot declare an attack this turn, also your opponent takes no battle damage from attacks involving it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "earthbound immortal" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
