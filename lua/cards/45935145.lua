-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45935145, "Wollow, Founder of the Drudge Dragons", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters you control gain 100 ATK/DEF for each card in your opponent's GY.",
    stat = { atk = 100, def = 100 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 card in your opponent's GY and detach 1 or 2 materials from this card, then activate the appropriate effect; \u{25cf} 1: Return it to the Deck.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "2: If the target is a monster, Special Summon it face-up, or in face-down Defens" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
        kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
