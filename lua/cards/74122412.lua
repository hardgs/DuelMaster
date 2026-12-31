-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74122412, "Nekroz of Gungnir", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can Ritual Summon this card with any \"Nekroz\" Ritual Spell Card. Must be Ritual Summoned, without using any Level 7 monsters, and cannot be Special Summoned by other ways. You can only use each of these effects of \"Nekroz of Gungnir\" once per turn.\n\u{25cf} During either player's turn: You can discard ",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
      kit.op(g, { op = "discard", n = 1, filter = { names = { "nekroz" } } })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
