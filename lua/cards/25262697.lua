-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25262697, "Gravekeeper's Assailant", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    description = "When this card declares an attack while \"Necrovalley\" is on the field: You can target 1 face-up monster your opponent controls; change that target's battle position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
