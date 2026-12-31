-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80889750, "Frightfur Sabre-Tooth", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    description = "When this card is Fusion Summoned: You can target 1 \"Frightfur\" monster in your GY; Special Summon it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "frightfur" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "All \"Frightfur\" monsters you control gain 400 ATK.",
    stat = { atk = 400 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "frightfur" }, kind = "monster" }, t, g) end,
  }
end)
