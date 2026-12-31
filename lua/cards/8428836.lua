-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8428836, "Underworld Ritual of Prediction", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card is used to Ritual Summon any \"Prediction Princess\" Ritual Monster from your hand or GY in face-up Attack Position or face-down Defense Position. You must also Tribute monsters from your hand or field, whose total Levels equal or exceed the Level of the Ritual Monster you Ritual Summon.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "prediction princess" }, kind = "monster", isRitual = true, faceUp = false }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "During the Standby Phase, if you control a \"Prediction Princess\" Ritual Monster: You can banish this card from your GY; Special Summon 1 non-Ritual \"Prediction Princess\" monster from your Deck in face-down Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "prediction princess" }, kind = "monster", notRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
