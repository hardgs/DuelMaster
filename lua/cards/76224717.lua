-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76224717, "Advance Zone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase of any turn in which you Tribute Summoned a monster(s): You can apply these effects, in sequence, based on the number of monsters you Tributed for Tribute Summons this turn.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1 or more: Destroy 1 Set card your opponent controls.", "2 or more: Draw 1 card.", "3 or more: Add 1 monster from your Graveyard to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { faceUp = false }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 3 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
