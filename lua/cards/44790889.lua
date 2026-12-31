-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44790889, "Hammer Bounzer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If your opponent controls a card and you control no cards, you can Normal Summon this card without Tributing. If this card attacks an opponent's monster, as long as you control no Spell/Trap Cards, your opponent cannot activate any Spell/Trap Cards until the end of the Damage Step.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
