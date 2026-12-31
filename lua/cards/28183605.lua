-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28183605, "Dragunity Dux", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can target 1 Level 3 or lower Dragon \"Dragunity\" monster in your GY; equip that target to this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "dragunity" }, race = "Dragon", kind = "monster", levelMax = 3 } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
