-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59496924, "Kozmo Landwalker", function(c)
  c:ignition{
    range = { "monster" },
    description = "If a \"Kozmo\" card(s) you control would be destroyed by battle or an opponent's card effect, you can destroy 1 other \"Kozmo\" card you control instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "kozmo" }, excludeSelf = true }, n = { min = 1, max = 1 } } })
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
