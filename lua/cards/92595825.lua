-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92595825, "Twilight Rose Black Knight", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control a Synchro Monster, Plant monsters you control gain 1000 ATK.",
    stat = { atk = 1000 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Plant", kind = "monster", isSynchro = true }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can Special Summon 1 \"Black Rose Dragon\" or 1 Level 4 or lower Plant monster from your GY, but negate its effects.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "black rose dragon" }, race = "Dragon", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can target 1 other Plant monster you control; increase or decrease its Level by 1.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Plant", kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "target", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
end)
