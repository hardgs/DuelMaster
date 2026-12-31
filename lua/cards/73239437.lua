-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73239437, "Double Hero Attack", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a Fusion Monster that lists \"Elemental HERO Neos\" as material: Target 1 \"HERO\" Fusion Monster in your GY; Special Summon it, ignoring its Summoning conditions.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "hero" }, kind = "monster", isFusion = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
