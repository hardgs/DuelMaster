-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38784726, "Rise of the Salamangreat", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card can be used to Ritual Summon any \"Salamangreat\" Ritual Monster. You must also Tribute monsters from your hand or field whose total Levels equal or exceed the Level of the Ritual Monster you Ritual Summon. If you control a FIRE Link Monster, you can also use \"Salamangreat\" monster(s) in you",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = "hand", filter = { names = { "salamangreat" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this card in its owner's possession is destroyed by an opponent's card effect: You can Special Summon 1 \"Salamangreat Emerald Eagle\" from your hand, ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "salamangreat emerald eagle" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
