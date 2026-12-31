-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23693634, "Colossal Fighter", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for every Warrior-Type monster in any Graveyard.",
    stat = { atk = 100 },
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard: You can target 1 Warrior-Type monster in either Graveyard; Special Summon that target.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { race = "Warrior", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
