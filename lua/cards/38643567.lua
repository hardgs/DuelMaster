-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38643567, "Inzektor Orb", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up \"Inzektor\" monster you control; equip this card to that target. It gains 500 ATK and DEF. When exactly 1 \"Inzektor\" monster you control is targeted by a card effect (except during the Damage Step): You can send this Equip Card to the Graveyard; negate that effect.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "inzektor" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
