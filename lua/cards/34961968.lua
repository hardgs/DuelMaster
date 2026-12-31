-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34961968, "Phantom Beast Thunder-Pegasus", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "attack_declared",
    description = "When your opponent's monster declares an attack, you can remove from play this card from your Graveyard to make the Battle Damage taken by 1 \"Gazelle the King of Mythical Beasts\" or \"Phantom Beast\" monster 0.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
