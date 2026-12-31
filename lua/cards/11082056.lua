-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11082056, "The Fang of Critias", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is also always treated as \"Legendary Dragon Critias\".)\nSend 1 Trap from your hand or field to the GY, that is listed on a Fusion Monster that can only be Special Summoned with \"The Fang of Critias\" (if that card is Set, reveal it), then Special Summon that Fusion Monster from your Extra D",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "trap" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
