-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74841885, "Sky Scourge Invicil", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card cannot be Special Summoned. If you Tribute Summon this card by Tributing 1 of the following monsters, this card gets the appropriate effect:\n\u{25cf} LIGHT Fairy-Type monster: Negate the effects of all Spell Cards.\n\u{25cf} DARK Fiend-Type monster: Negate the effects of all Trap Cards.",
    operation = function(g)
      kit.op(g, { op = "tributeSummon", sel = { t = "self" }, tributes = { t = "cards", who = "me", where = "monster", filter = { race = "Fairy", attribute = "LIGHT", kind = "spell" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "trap" }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
