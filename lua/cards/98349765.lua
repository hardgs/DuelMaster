-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98349765, "Layer 19: \"Preventing the Invasion! The Pitch-Black Super Quantum!!\"", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects (but you can only use each effect of \"Layer 19: \"Preventing the Invasion! The Pitch-Black Super Quantum!!\"\" once per turn); \u{25cf} Target 1 Attack Position monster on the field; change it to Defense Position.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "If you control a \"Super Quant\" monster: Special Summon 1 \"Super Quant\" monster f", "Set 1 \"Super Quant\" Trap from your Deck. It can be activated this turn." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "super quant" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
      end
      if opt == 2 then
        kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "super quant" }, kind = "trap" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
