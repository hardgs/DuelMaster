-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79418153, "Lancer Archfiend", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "Once per turn, when your monster declares an attack on your opponent's Defense Position monster: You can activate this effect; during that battle, if that monster attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
