-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34627841, "Kaibaman", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Tribute this card; Special Summon 1 \"Blue-Eyes White Dragon\" from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "blue-eyes white dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
