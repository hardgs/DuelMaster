-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89091772, "Superheavy Samurai Magnet", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can Special Summon 1 Level 4 or lower \"Superheavy Samurai\" monster from your hand, then change this card to Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "superheavy samurai" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "changePos", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Monsters your opponent controls cannot attack any monsters, except this one.",
    props = { "cannot_attack" },
    appliesTo = function(g, t) return t.controller == g.opponent and t:isMonster() end,
  }
end)
