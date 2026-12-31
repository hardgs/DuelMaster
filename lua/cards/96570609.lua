-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96570609, "Ehther the Heavenly Monarch", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Summon this card by Tributing 1 Tribute Summoned monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "tribute_summoned",
    description = "If this card is Tribute Summoned: You can send 2 \"Monarch\" Spell/Trap Cards with different names from your hand and/or Deck to the Graveyard, and if you do, Special Summon 1 monster with 2400 or more ATK and 1000 DEF from your Deck, but return it to the hand during the End Phase.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "deck", "hand" }, filter = { names = { "monarch" }, kind = "spelltrap" }, n = { min = 2, max = 2 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", atkMin = 2400 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your opponent's Main Phase, if this card is in your hand: You can banish 1 \"Monarch\" Spell/Trap Card from your Graveyard; immediately after this effect resolves, Tribute Summon this card (this is a Quick Effect).",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "monarch" }, kind = "spelltrap" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
