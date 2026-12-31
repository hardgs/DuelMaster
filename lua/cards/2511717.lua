-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2511717, "Legendary Six Samurai - Kageki", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can Special Summon 1 Level 4 or lower \"Six Samurai\" monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "six samurai" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While you control a \"Six Samurai\" monster with a different name, this card gains 1500 ATK.",
    stat = { atk = 1500 },
  }
end)
