-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86157908, "Performapal Odd-Eyes Unicorn", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "Once, while this card is in your Pendulum Zone, when your \"Odd-Eyes\" monster declares an attack: You can target 1 other \"Performapal\" monster you control; that attacking monster gains ATK equal to the original ATK of the targeted monster on the field, until the end of the Battle Phase (even if this ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "performapal" }, kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Normal or Special Summoned: You can target 1 \"Performapal\" monster in your GY; gain LP equal to its ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "performapal" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
