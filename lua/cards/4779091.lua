-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4779091, "Yubel - Terror Incarnate", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "Before damage calculation, when this face-up Attack Position card is attacked by an opponent's monster: Inflict damage to your opponent equal to that monster's ATK.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your End Phase: Destroy all other monsters on the field.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "When this face-up card leaves the field: You can Special Summon 1 \"Yubel - The Ultimate Nightmare\" from your hand, Deck, or Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "yubel - the ultimate nightmare" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
