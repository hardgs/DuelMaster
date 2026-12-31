-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82627406, "Kiwi Magician Girl", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "You can discard this card; \"Magician Girl\" monsters you currently control gain 300 ATK and DEF for each \"Magician Girl\" monster with different names on the field and in the Graveyards, until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "Spellcaster-Type monsters you control cannot be destroyed by card effects, and your opponent cannot target them with card effects.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Spellcaster", kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
