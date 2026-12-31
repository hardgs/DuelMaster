-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73664385, "Verre Magic - Lacrima of Light", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Magistus\" and \"Witchcrafter\" card.)\nActivate 1 of these effects (but you can only use each effect of \"Verre Magic - Lacrima of Light\" once per turn); \u{25cf} If you control a \"Magistus\" or \"Witchcrafter\" monster: Send 1 Spellcaster monster or 1 Spell from your Deck to th",
    operation = function(g)
      local opt = g:selectOption(g.player, { "When your opponent activates a card or effect: Special Summon 1 \"Magistus\" or \"W" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "magistus", "witchcrafter" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
