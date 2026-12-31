-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25857246, "Nekroz of Valkyrus", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can Ritual Summon this card with any \"Nekroz\" Ritual Spell. Must be Ritual Summoned, without using any Level 8 monsters. You can only use each of these effects of \"Nekroz of Valkyrus\" once per turn.\n\u{25cf} When an opponent's monster declares an attack: You can banish 1 \"Nekroz\" card from your GY and ",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "nekroz" } }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 2 } } })
    end,
  }
end)
