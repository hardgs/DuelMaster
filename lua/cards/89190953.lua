-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89190953, "Dimension Fusion Destruction", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Banish from your hand, field, and/or GY, the Fusion Materials that are listed on a \"Phantasm\" Fusion Monster, then Special Summon that Fusion Monster from your Extra Deck, ignoring its Summoning conditions. You take no battle damage from attacks involving the monster Special Summoned by this effect.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
end)
