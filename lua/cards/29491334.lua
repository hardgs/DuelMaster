-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29491334, "Kozmo DOG Fighter", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Standby Phase: You can Special Summon 1 \"DOG Fighter Token\" (Machine-Type/DARK/Level 6/ATK 2000/DEF 2400).",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "DOG Fighter", atk = 0, def = 0, level = 6, attribute = "DARK" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "If this card is destroyed by battle or card effect and sent to the Graveyard: You can banish this card from your Graveyard; Special Summon 1 Level 5 or lower \"Kozmo\" monster from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "kozmo" }, kind = "monster", levelMax = 5 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
