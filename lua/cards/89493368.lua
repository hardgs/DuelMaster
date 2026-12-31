-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89493368, "Summon Reactor SK", function(c)
  c:ignition{
    range = { "monster" },
    description = "The first time a monster(s) is Summoned to your opponent's side of the field each turn, inflict 800 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "You can send 1 face-up \"Trap Reactor\u{30fb}Y FI\", 1 face-up \"Spell Reactor\u{30fb}RE\" and this face-up card you control to the Graveyard to Special Summon 1 \"Flying Fortress SKY FIRE\" from your hand, Deck, or Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "flying fortress sky fire" }, attribute = "FIRE", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
