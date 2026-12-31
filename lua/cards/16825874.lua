-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16825874, "Eccentric Boy", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When using this card as a Synchro Material Monster, the other Synchro Material Monster is 1 monster in your hand. The Synchro Monster that used this card as a Synchro Material Monster cannot activate its effect, its effect(s) is negated, and it is removed from play when removed from the field.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
