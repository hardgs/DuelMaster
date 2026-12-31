-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92720564, "Morphtronic Boomboxen", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "\u{25cf} While in Attack Position, this card can attack twice during each Battle Phase.\n\u{25cf} Once per turn, while in Defense Position, when a face-up \"Morphtronic\" monster you control is targeted for an attack: You can negate the attack.",
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
end)
