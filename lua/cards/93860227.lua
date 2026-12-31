-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93860227, "Necroquip Princess", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster(s) is sent from the hand to the GY to activate a card or effect: You can activate 1 of these effects; \u{25cf} Equip 1 of those monsters to this card as an Equip Spell that gives it 500 ATK.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Draw 1 card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
