-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43925870, "Windmill Genex", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each face-down Spell and Trap Card on the field.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap", faceUp = false } }, g) end },
  }
  c:ignition{
    range = { "hand" },
    description = "You can send 1 card from your hand to the Graveyard to select and destroy 1 face-down Spell or Trap Card.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spell", faceUp = false }, n = { min = 1, max = 1 } } })
    end,
  }
end)
