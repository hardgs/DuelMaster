-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17725109, "Roar of the Blue-Eyed Dragons", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Special Summon in Defense Position, 1 \"Blue-Eyes\" monster from your Deck, GY, or banishment (but if you control no \"Blue-Eyes White Dragon\", you can only Special Summon \"Blue-Eyes White Dragon\" with this effect), also you cannot Special Summon from the Extra Deck for the rest of this turn, except Dr",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "blue-eyes" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card from your GY; Fusion Summon 1 Fusion Monster from your Extra Deck, using monsters from your hand or field, including a \"Blue-Eyes\" monster.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { names = { "blue-eyes" }, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
