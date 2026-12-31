-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92932860, "Performapal Miss Director", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this card is in Defense Position, your \"Odd-Eyes\" monsters cannot be destroyed by battle, also you take no battle damage from that battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "odd-eyes" }, kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 Level 1 monster in your GY; Special Summon it, but negate its effects (if any), and if you do, immediately after this effect resolves, Synchro Summon 1 Synchro Monster using only that monster and this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster", level = 1 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "extraSummon", kind = "synchro", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
