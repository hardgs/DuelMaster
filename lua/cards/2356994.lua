-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2356994, "Great Long Nose", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "If this card inflicts Battle Damage to your opponent's Life Points, your opponent skips their next Battle Phase.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
