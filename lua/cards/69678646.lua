-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69678646, "Stellarnova Bonds", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Xyz Monsters.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Discard 1 card, and if you do, Special Summon 1 \"tellarknight\" or \"Constellar\" m", "Target face-up monsters your opponent controls, up to the number of \"tellarknigh" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "discard", n = 1, filter = {} })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "tellarknight", "constellar" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "addProp", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "monster", who = "opponent", filter = { names = { "tellarknight", "constellar" }, kind = "monster", faceUp = true } }, prop = "negated_effects", dur = "end_turn" })
      end
    end,
  }
end)
