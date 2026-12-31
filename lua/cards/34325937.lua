-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34325937, "Unification of the Cubic Lords", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Fusion Summon 1 \"Cubic\" Fusion Monster from your Extra Deck, using monsters from your hand or field as Fusion Materials. If a face-up \"Cubic\" monster is destroyed by battle or leaves the field: You can banish this card from your Graveyard; Special Summon 1 Level 4 or lower \"Cubic\" monster from your ",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "cubic" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
