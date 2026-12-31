-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84124261, "Number 39: Utopia Roots", function(c)
  c:ignition{
    range = { "monster" },
    description = "When any player's monster declares an attack: You can detach 1 Xyz Material from this card; negate the attack, and if you negated an Xyz Monster's attack, this card gains ATK equal to that monster's Rank x 500.",
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
end)
