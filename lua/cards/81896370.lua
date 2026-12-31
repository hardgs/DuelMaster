-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81896370, "Swift Birdman Joe", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If you Tribute Summon this card by Tributing a WIND monster, return all Spell and Trap Cards on the field to the owners' hands.",
    operation = function(g)
      kit.op(g, { op = "tributeSummon", sel = { t = "self" }, tributes = { t = "cards", who = "me", where = "monster", filter = { attribute = "WIND", kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
