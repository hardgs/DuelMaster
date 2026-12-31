-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31444249, "Void Imagination", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can send this card to the Graveyard; Fusion Summon 1 \"Infernoid\" Fusion Monster from your Extra Deck, using monsters from your hand or your side of the field as Fusion Materials. If your opponent controls a monster that was Special Summoned from the Extra Deck, and you do not, you can also use u",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "infernoid" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
