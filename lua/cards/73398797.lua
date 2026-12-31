-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73398797, "Paladin of White Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "At the start of the Damage Step, if this card attacks a face-down Defense Position monster: Destroy that face-down monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = false }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "You can Tribute this card; Special Summon 1 \"Blue-Eyes White Dragon\" from your hand or Deck, but \"Blue-Eyes White Dragons\" cannot attack for the rest of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "blue-eyes white dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
