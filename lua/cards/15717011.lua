-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15717011, "The Light - Hex-Sealed Fusion", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Fusion Material Monsters on the field, including this face-up card; Special Summon 1 corresponding LIGHT Fusion Monster from your Extra Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster", isFusion = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { attribute = "LIGHT", kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
