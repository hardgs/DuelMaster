-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52645235, "Epurrely Happiness", function(c)
  c:ignition{
    range = { "monster" },
    description = "At the end of the Damage Step, if this card battled: You can add 1 \"Purrely\" card from your Deck to your hand, also, if this card has \"Purrely Happy Memory\" as material, you can halve the ATK of 1 face-up monster on the field.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "purrely" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "scaleStat", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, key = "atk", factor = 0.5, dur = "permanent" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Up to thrice per turn, when you activate a \"Purrely\" Quick-Play Spell Card (Quick Effect): You can attach that card on the field to this card as material, then you can return 1 Spell/Trap your opponent controls to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
