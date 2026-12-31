-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20849090, "Kozmo Forerunner", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be targeted by an opponent's card effects.",
    props = { "cannot_be_targeted" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your Standby Phase: Gain 1000 LP.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "If this card is destroyed by battle or card effect and sent to the Graveyard: You can banish this card from your Graveyard; Special Summon 1 Level 6 or lower \"Kozmo\" monster from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "kozmo" }, kind = "monster", levelMax = 6 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
