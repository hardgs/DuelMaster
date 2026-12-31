-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14989021, "Simorgh, Bird of Divinity", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card cannot be Special Summoned. If you Tribute Summon this card, all Tributes must be WIND. Each player takes 1000 damage during each of their End Phases, while this card remains face-up on the field. This damage is decreased by 500 for each Spell/Trap Card the player controls.",
    operation = function(g)
      g:damage(g.player, 1000)
      g:damage(g.opponent, 1000)
    end,
  }
end)
