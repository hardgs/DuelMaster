-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52068432, "Nekroz of Trishula", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can Ritual Summon this card with any \"Nekroz\" Ritual Spell. Must be Ritual Summoned, without using any Level 9 monsters. You can only use each of these effects of \"Nekroz of Trishula\" once per turn.\n\u{25cf} When a card or effect is activated that targets a \"Nekroz\" monster(s) you control (Quick Effect",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
