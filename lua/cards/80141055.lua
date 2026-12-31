-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80141055, "Bearblocker", function(c)
  c:continuous{
    range = { "monster" },
    description = "If a Set card(s) in your Spell & Trap Zone is destroyed by an opponent's card effect: This card gains 800 ATK until the end of this turn.",
    stat = { atk = 800 },
  }
end)
