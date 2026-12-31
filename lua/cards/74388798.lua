-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74388798, "Silent Swordsman LV5", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by your opponent's Spell effects.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "hand" },
    description = "During your next Standby Phase after this card inflicts battle damage to your opponent by a direct attack: You can send this face-up card to the Graveyard; Special Summon 1 \"Silent Swordsman LV7\" from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "silent swordsman lv7" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
