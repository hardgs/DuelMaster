-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65400671, "Crystron Halqifibrax Prism", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: You can Special Summon 1 Tuner from your Extra Deck in Defense Position, with a Level less than or equal to the total original Levels of the monsters used as material.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's Main or Battle Phase (Quick Effect): You can banish this card you control; Special Summon 3 \"Crystron Tokens\" (Machine/WATER/Level 1/ATK 0/DEF 0), but they cannot be Tributed.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 3, name = "Crystron Tokens", atk = 0, def = 0, level = 1, attribute = "WATER" })
    end,
  }
end)
