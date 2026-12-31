-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26357901, "Imprudent Intrusion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Your LP must be lower than your opponent's to activate and to resolve this effect. Activate 1 of these effects; \u{25cf} Destroy 1 monster your opponent controls with ATK less than or equal to the difference in LP.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 monster from your GY with ATK less than or equal to the differe" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
